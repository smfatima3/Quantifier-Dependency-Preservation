"""Run the selected design for one checkpoint. Each call and each accepted round can resume."""
import json
import os
import random
import re
import shutil
import sqlite3
import subprocess
import sys
import time
from collections import defaultdict
from contextlib import closing
from pathlib import Path
import torch
from transformers import AutoModelForCausalLM, AutoTokenizer
import encoders
import judge
import study

class Generator:
    def __init__(self,label,root,assets):
        self.label=label;self.root=root
        repo,revision=study.MODELS[label]
        assert torch.cuda.is_available() and torch.cuda.is_bf16_supported(),"Select a BF16-capable Colab GPU."
        major_free=torch.cuda.mem_get_info()[0]/2**30
        self.batch=2 if major_free<28 else 8
        self.tok=AutoTokenizer.from_pretrained(repo,revision=revision,trust_remote_code=False)
        self.tok.padding_side="left"
        if self.tok.pad_token_id is None:self.tok.pad_token=self.tok.eos_token
        self.model=AutoModelForCausalLM.from_pretrained(repo,revision=revision,torch_dtype=torch.bfloat16,
            attn_implementation="sdpa",device_map={"":"cuda:0"},use_safetensors=True,trust_remote_code=False).eval()
        self.persist=root/(label+".sqlite")
        local=Path(os.environ["QM_LOCAL"])/(root.name+"-"+label+".sqlite")
        if self.persist.exists() and not local.exists():shutil.copyfile(self.persist,local)
        self.db=sqlite3.connect(local)
        self.db.execute("create table if not exists calls(hash text primary key,prompt text,raw text,answer text,input_tokens integer,output_tokens integer,limit_tokens integer,truncated integer,phase text)")
        self.db.execute("create table if not exists links(key text primary key,hash text)")
        self.last_backup=time.monotonic()
        self.selector=encoders.SentenceSelector(str(assets/"bert"),True).eval()
        self.selector.load_state_dict(torch.load(assets/"selector.pt",map_location="cpu",weights_only=True))
        self.grade_cache={}
        runtime=dict(model=repo,revision=revision,torch=torch.__version__,
            cuda=torch.version.cuda,gpu=torch.cuda.get_device_name(0),gpu_bytes=torch.cuda.get_device_properties(0).total_memory,batch=self.batch,
            lean=subprocess.check_output(["lean","--version"],text=True).strip())
        diary=root/(label+"-environment.json")
        sessions=json.loads(diary.read_text()) if diary.exists() else []
        sessions.append(runtime|{"start_utc":time.strftime("%Y-%m-%dT%H:%M:%SZ",time.gmtime())})
        study.save(diary,sessions)

    def checkpoint(self):
        dest=self.persist.with_suffix(".partial")
        with closing(sqlite3.connect(dest)) as d:self.db.backup(d)
        dest.replace(self.persist);self.last_backup=time.monotonic()

    def count(self,x):return len(self.tok.encode(x,add_special_tokens=False))

    def generate(self,requests,phase,answer_limit):
        if not requests:return {}
        rendered={};keys={};answers={}
        # StepFun's authors seed a thinking block. Give it a separate allowance and
        # score only the final answer. Log both total and final lengths for audit.
        total=answer_limit+(1024 if self.label=="stepfun" else 0)
        for key,body in requests.items():
            p=self.tok.apply_chat_template([{"role":"system","content":study.SYSTEM},{"role":"user","content":body}],tokenize=False,add_generation_prompt=True)
            if self.label=="stepfun" and not p.rstrip().endswith("<think>"):p+="<think>"
            h=study.digest((str(total)+"\n"+p).encode())
            keys[key]=h;rendered[h]=p
            old=self.db.execute("select hash from links where key=?",(key,)).fetchone()
            if old and old[0]!=h:raise RuntimeError("Prompt differs on resume: "+key)
        todo=[]
        for h in rendered:
            old=self.db.execute("select answer from calls where hash=?",(h,)).fetchone()
            if old:answers[h]=old[0]
            else:todo.append(h)
        todo.sort(key=lambda h:len(rendered[h]))
        at=0
        while at<len(todo):
            hs=todo[at:at+self.batch]
            enc=self.tok([rendered[h] for h in hs],padding=True,add_special_tokens=False,return_tensors="pt").to("cuda")
            assert enc.input_ids.shape[1]+total<=self.model.config.max_position_embeddings
            try:
                with torch.inference_mode():
                    generated=self.model.generate(**enc,max_new_tokens=total,do_sample=False,use_cache=True,pad_token_id=self.tok.pad_token_id)
                tokens=generated[:,enc.input_ids.shape[1]:].tolist()
                del generated
            except torch.OutOfMemoryError:
                if self.batch==1:raise
                self.batch=max(1,self.batch//2);del enc;torch.cuda.empty_cache();continue
            eos=self.model.generation_config.eos_token_id
            stops={eos} if isinstance(eos,int) else set(eos or [self.tok.eos_token_id])
            with self.db:
                for i,(h,ids) in enumerate(zip(hs,tokens)):
                    length=next((k+1 for k,v in enumerate(ids) if v in stops),len(ids))
                    ids=ids[:length]
                    raw=self.tok.decode(ids,skip_special_tokens=False)
                    if self.label=="stepfun":
                        # The tokenizer may treat the closing marker as a special token.
                        clean=raw.split("</think>",1)[1] if "</think>" in raw else ""
                        for mark in self.tok.all_special_tokens:
                            if mark:clean=clean.replace(mark,"")
                        final_ids=self.tok.encode(clean.strip(),add_special_tokens=False)
                        answer=self.tok.decode(final_ids[:answer_limit],skip_special_tokens=True).strip()
                    else:answer=self.tok.decode(ids,skip_special_tokens=True).strip()
                    answers[h]=answer
                    self.db.execute("insert into calls values(?,?,?,?,?,?,?,?,?)",(h,rendered[h],raw,answer,int(enc.attention_mask[i].sum()),length,total,int(length==total and ids[-1] not in stops),phase))
            at+=len(hs)
            if time.monotonic()-self.last_backup>=90:self.checkpoint()
        with self.db:self.db.executemany("insert or ignore into links values(?,?)",keys.items())
        return {k:answers[h] for k,h in keys.items()}

    def validity(self,raws,states):
        results={};pending={}
        for k,v in raws.items():
            s=states[k]["source"];x=judge.clean(v);ident=(s["id"],s["variant"],x)
            if not x:results[k]="I"
            elif not judge.admitted(x,s):results[k]="U"
            elif ident in self.grade_cache:results[k]=self.grade_cache[ident]
            else:pending.setdefault(ident,[]).append(k)
        ids=list(pending)
        for at in range(0,len(ids),24):
            sub=ids[at:at+24]
            programs=[judge.defs(states[pending[h][0]]["source"],h[2]) for h in sub]
            for h,v in zip(sub,judge.batch(programs),strict=True):
                result={"ok":"typed","timeout":"U","error":"I"}[v];self.grade_cache[h]=result
                for k in pending[h]:results[k]=result
        return results


def main(label,root,assets):
    plan=json.loads((root/"plan.json").read_text());bank=json.loads((assets/"bank.json").read_text())
    ordinary={s["id"]:s for s in bank["core"]+bank["external"]};renamed={s["id"]:s for s in bank["renamed"]}
    out=root/(label+"-records");out.mkdir(exist_ok=True)
    jobs=[t for t in plan["tasks"] if t["model"]==label]
    if all((out/(t["key"].replace("/","_")+".json")).exists() for t in jobs) and (root/(label+"-done.json")).exists():
        print(label,"already complete");return
    reader=Generator(label,root,assets);rng=random.Random(614);rng.shuffle(jobs)
    states={}
    for t in jobs:
        k=t["key"];p=out/(k.replace("/","_")+".json");s=(renamed if t["variant"]=="names" else ordinary)[t["sid"]]
        if p.exists():
            saved=json.loads(p.read_text())
            if len(saved["trace"])==t["rounds"]:continue
        else:
            def writer(task,payload):
                key=k+"/writer";return reader.generate({key:task+"\n\n"+payload},"writer",96)[key]
            mem,meta=study.record(s,t,reader.count,encoders,writer,reader.selector)
            saved=dict(**t,initial_mem=mem,metadata=meta,trace=[])
        current=study.initial(s,t)
        for row in saved["trace"]:
            if row["validity"]=="typed":current=judge.clean(row["lean"])
        states[k]=dict(t=t,path=p,source=s,saved=saved,mem=saved["trace"][-1]["memory"] if saved["trace"] else saved["initial_mem"],current=current)
    for i in range(1,7):
        active={k:a for k,a in states.items() if len(a["saved"]["trace"])+1==i and i<=a["t"]["rounds"]}
        if not active:continue
        def gen(req,phase,cap):
            suffix=f"/{i}/{phase}"
            result=reader.generate({k+suffix:v for k,v in req.items()},phase,cap)
            return {k:result[k+suffix] for k in req}
        def pr(a,ins,current):return study.prompt(a["t"],a["source"],a["mem"],ins,current)
        roll={k:pr(a,"Update the previous memory from the latest working statement. Write "+("a compact dependency record" if a["t"]["arm"]=="D" else "plain English")+" in at most 60 tokens. Return the record alone.",a["current"]) for k,a in active.items() if i>1 and a["t"]["condition"]=="rolling"}
        for k,txt in gen(roll,"update",80).items():
            ids=reader.tok.encode(txt,add_special_tokens=False)[:64]
            while reader.count("Memory:\n"+reader.tok.decode(ids))>64:ids.pop()
            active[k]["mem"]="Memory:\n"+reader.tok.decode(ids)
        en={k:pr(a,study.EN if a["t"]["variant"]!="prompt" else "State in ordinary mathematical English precisely what follows. Keep the argument order and every scope constraint. Use at most four sentences.",a["current"]) for k,a in active.items() if a["t"]["block"] not in ("direct","scaffold")}
        english=gen(en,"english",112)
        english.update(gen({k:en[k]+"\nReturn a nonempty English statement." for k,v in english.items() if not study.english_ok(v)},"english_retry",112))
        req={}
        for k,a in active.items():
            if k in english:
                if study.english_ok(english[k]):
                    ins=study.BACK if a["t"]["variant"]!="prompt" else "Formalize the prose as one well-typed Lean 4 proposition over the displayed parameters. Keep every quantifier and argument role. Return only the proposition."
                    req[k]=pr(a,ins,english[k])
            else:
                ins=study.DIRECT
                if a["t"]["block"]=="scaffold":ins+="\n"+study.scaffold(a["source"])
                req[k]=pr(a,ins,a["current"])
        lean=gen(req,"lean",160);labels=reader.validity(lean,active)
        revised=gen({k:req[k]+"\nThe expression failed to elaborate. Return a well-typed Lean proposition alone." for k,l in labels.items() if l=="I"},"lean_retry",160)
        lean.update(revised);labels.update(reader.validity(revised,active))
        reader.checkpoint()  # make the ledger durable before committing dependent rows
        for k,a in active.items():
            v=labels.get(k,"I");x=lean.get(k,"")
            n=reader.count(a["mem"])
            assert a["t"]["arm"]=="Copy" or n<=a["t"]["b"]
            a["saved"]["trace"].append(dict(round=i,input=a["current"],memory=a["mem"],tokens=n,english=english.get(k,""),lean=x,validity=v))
            if v=="typed":a["current"]=judge.clean(x)
            study.save(a["path"],a["saved"])
        print(f"{label} completed round {i} on {len(active)} trajectories",flush=True)
    reader.checkpoint()
    study.save(root/(label+"-done.json"),{"trajectories":len(jobs),"calls":reader.db.execute("select count(*) from calls").fetchone()[0]})
    reader.db.close()

if __name__=="__main__":main(sys.argv[1],Path(sys.argv[2]),Path(sys.argv[3]))

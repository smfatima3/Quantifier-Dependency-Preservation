"""Text-only L4 runner. Each model runs in its own process."""
from pathlib import Path
import sys,os,sqlite3,random,hashlib,json,time,subprocess,shutil,gc
from contextlib import closing
import torch,transformers,tokenizers,accelerate
from transformers.utils import import_utils
for name in ('_torchvision_available','_librosa_available','_torchaudio_available'):
    setattr(import_utils,name,False)
from transformers import AutoTokenizer,AutoModelForCausalLM,AutoConfig
from huggingface_hub import hf_hub_download
from storage import snapshot,progress,digest_file
import study,judge,encoders
assert transformers.__version__=='4.52.4' and tokenizers.__version__=='0.21.4'
def folder(label):return Path('assets/tokenizers')/label
def get_tokenizer(label):
    tok=AutoTokenizer.from_pretrained(folder(label),local_files_only=True,use_fast=True,trust_remote_code=False,padding_side='left')
    config=AutoConfig.from_pretrained(folder(label),local_files_only=True,trust_remote_code=False)
    assert tok.is_fast and tok.bos_token_id==config.bos_token_id and tok.eos_token_id==config.eos_token_id
    assert config.model_type=={'rho':'mistral','deepseek':'llama'}[label]
    if tok.pad_token_id is None:tok.pad_token=tok.eos_token
    assert tok.padding_side=='left'
    return tok
def render(label,tok,body):
    content=study.SYSTEM+'\n\n'+body
    if label=='rho':
        return tok.bos_token+'Question: '+content+'\n\nAnswer:'
    if label=='deepseek':
        return tok.apply_chat_template([{'role':'user','content':content}],tokenize=False,add_generation_prompt=True)
    raise ValueError(label)
def fetch(label):
    repo,rev=study.MODELS[label]
    weights=json.loads(Path('assets/weights.json').read_bytes())[label]
    dest=Path('weights')/label
    dest.mkdir(parents=True,exist_ok=True)
    for src in folder(label).iterdir():
        if src.is_file():shutil.copyfile(src,dest/src.name)
    for n,meta in weights.items():
        progress(phase=label+' · verifying or downloading '+n)
        path=dest/n
        if path.is_file() and path.stat().st_size==meta['size'] and digest_file(path)==meta['sha256']:continue
        if shutil.disk_usage(dest).free<meta['size']+900_000_000:raise IOError('Free more local Colab disk space or resume on a fresh VM.')
        for i in range(4):
            try:
                hf_hub_download(repo_id=repo,revision=rev,filename=n,local_dir=str(dest),force_download=path.exists(),token=False)
                if path.stat().st_size!=meta['size'] or digest_file(path)!=meta['sha256']:raise IOError('Shard checksum mismatch '+n)
                break
            except Exception as error:
                if i==3:raise
                print('Retrying shard',n,type(error).__name__,flush=True)
                time.sleep(4*(i+1))
    return dest
def load_model(directory,device,label):
    model,info=AutoModelForCausalLM.from_pretrained(directory,local_files_only=True,trust_remote_code=False,
        torch_dtype=torch.bfloat16,device_map={'':device},low_cpu_mem_usage=True,attn_implementation='sdpa',
        weights_only=True,use_safetensors=(label=='rho'),output_loading_info=True)
    for k in ('missing_keys','mismatched_keys','error_msgs'):
        if info.get(k):raise RuntimeError(f'Checkpoint loading issue {k} {info[k][:4]}')
    unexpected=[k for k in info.get('unexpected_keys',[]) if not k.endswith('.rotary_emb.inv_freq')]
    if unexpected:raise RuntimeError('Unexpected weights '+str(unexpected[:3]))
    assert next(model.parameters()).dtype==torch.bfloat16
    return model.eval()
def verify_inputs(label,root,assets):
    tok=get_tokenizer(label)
    bank=json.loads((assets/'bank.json').read_bytes())
    selector=json.loads((assets/'frozen_rankings.json').read_bytes())
    base={s['id']:s for s in bank['core']+bank['external']}
    alt={s['id']:s for s in bank['renamed']}
    seen={}
    count=lambda x:len(tok.encode(x,add_special_tokens=False))
    for task in json.loads((root/'plan.json').read_bytes())['tasks']:
        if task['model']!=label or task['arm']=='SCH_state':continue
        s=(alt if task['variant']=='names' else base)[task['sid']]
        mem,meta=study.record(s,task,count,encoders,None,selector)
        assert task['arm']=='Copy' or count(mem)<=task['b']
        if task['arm']=='D':seen[task['key']]=meta['kept']
        if task['arm']=='E':assert seen[task['key'].replace('/E/','/D/')]==meta['kept']
        test=render(label,tok,study.prompt(task,s,mem,study.DIRECT,study.initial(s,task)))
        ids=tok.encode(test,add_special_tokens=False)
        assert ids[0]==tok.bos_token_id and ids.count(tok.bos_token_id)==1 and len(ids)+160<=4096
    print(label,'tokenizer, prompt boundary and frozen memory policies checked.',flush=True)


class Generator:
    def __init__(self,label,root,assets):
        assert label in study.NEW
        self.label=label
        self.root=root
        self.db=sqlite3.connect(root/(label+'.sqlite'),timeout=30)
        self.db.execute('pragma journal_mode=delete')
        self.db.execute('create table if not exists calls(hash text primary key,prompt text,raw text,answer text,input_tokens integer,output_tokens integer,limit_tokens integer,truncated integer,phase text)')
        self.db.execute('create table if not exists links(key text primary key,hash text)')
        self.db.commit()
        self.selector=json.loads((assets/'frozen_rankings.json').read_bytes())
        self.grade_cache={}
        self.last_backup=time.monotonic()
        self.last_feedback=0
        self.model=None
        self.round=0
        self.batch=int(os.environ.get('QM_BATCH','4'))
        assert self.batch in (1,2,4,8)
        self.tok=get_tokenizer(label)
        self.stops=[self.tok.eos_token_id]
        self.checked_outputs=0
        self.n_calls=self.db.execute('select count(*) from calls').fetchone()[0]
        self.total_rounds=0
        self.device='cuda:0'
        self.guard=os.environ.get('QM_GUARD','1')=='1'
        self.consecutive_bad=0
        self.last_phase=None
    def ensure_loaded(self):
        if self.model is not None:return
        assert torch.cuda.is_available() and torch.cuda.is_bf16_supported(),'Select a Colab L4, then resume.'
        free=torch.cuda.mem_get_info()[0]/2**30
        if free<16:raise RuntimeError(f'Only {free:.1f} GiB of VRAM free. Release other GPU models and rerun.')
        if free<19:self.batch=min(self.batch,2)
        print(self.label,torch.cuda.get_device_name(0),'free GiB',round(free,1),flush=True)
        directory=fetch(self.label)
        progress(phase='Loading '+self.label,calls=self.n_calls,checkpoints=self.total_rounds)
        self.model=load_model(directory,self.device,self.label)
        assert self.model.config.max_position_embeddings>=4096
        repo,revision=study.MODELS[self.label]
        study.save(self.root/(self.label+'-runtime.json'),dict(stops=self.stops,attention='sdpa',decoding='greedy',dtype='BF16',initial_batch=self.batch,
            prompt_style='plain question completion' if self.label=='rho' else 'native single user chat'))
        diary=self.root/(self.label+'-environment.json')
        sessions=json.loads(diary.read_bytes()) if diary.exists() else []
        sessions.append(dict(model=repo,revision=revision,torch=torch.__version__,transformers=transformers.__version__,
            tokenizers=tokenizers.__version__,python=sys.version,cuda=torch.version.cuda,gpu=torch.cuda.get_device_name(0),
            gpu_bytes=torch.cuda.get_device_properties(0).total_memory,batch=self.batch,
            lean=subprocess.check_output(['lean','--version'],text=True).strip(),start_utc=time.strftime('%Y-%m-%dT%H:%M:%SZ',time.gmtime())))
        study.save(diary,sessions)
    def checkpoint(self):
        self.db.commit()
        snapshot('generation')
        self.last_backup=time.monotonic()
    def count(self,x):return len(self.tok.encode(x,add_special_tokens=False))
    def infer(self,prompts,total):
        self.ensure_loaded()
        enc=self.tok(prompts,padding=True,add_special_tokens=False,return_tensors='pt').to(self.device)
        assert enc.input_ids.shape[1]+total<=self.model.config.max_position_embeddings
        assert (((enc.input_ids==self.tok.bos_token_id)&enc.attention_mask.bool()).sum(1)>=1).all(),'Unexpected BOS token in prompt'
        with torch.inference_mode():
            output=self.model.generate(**enc,max_new_tokens=total,do_sample=False,use_cache=True,
                                       pad_token_id=self.tok.pad_token_id,eos_token_id=self.stops)
        return output[:,enc.input_ids.shape[1]:].tolist(),enc.attention_mask.sum(1).tolist()
    def generate(self,requests,phase,answer_limit):
        if not requests:return {}
        rendered={}
        keys={}
        answers={}
        total=answer_limit
        for key,body in requests.items():
            p=render(self.label,self.tok,body)
            h=study.digest((str(total)+'\n'+p).encode())
            keys[key]=h
            rendered[h]=p
            old=self.db.execute('select hash from links where key=?',(key,)).fetchone()
            if old and old[0]!=h:raise RuntimeError('Prompt differs on resume '+key)
        todo=[]
        for h in rendered:
            old=self.db.execute('select answer from calls where hash=?',(h,)).fetchone()
            if old:answers[h]=old[0]
            else:todo.append(h)
        todo.sort(key=lambda h:len(rendered[h]))
        at=0
        if phase!=self.last_phase:
            self.consecutive_bad=0
            self.last_phase=phase
        while at<len(todo):
            hs=todo[at:at+self.batch]
            oom=False
            try:
                tokens,lengths=self.infer([rendered[h] for h in hs],total)
            except torch.cuda.OutOfMemoryError:
                if self.batch==1 or self.model is None:raise
                self.batch=max(1,self.batch//2)
                print('Reducing batch to',self.batch,flush=True)
                oom=True
            if oom:
                gc.collect()
                torch.cuda.empty_cache()
                continue
            with self.db:
                for h,ids,n in zip(hs,tokens,lengths,strict=True):
                    length=next((j+1 for j,v in enumerate(ids) if v in self.stops),len(ids))
                    ids=ids[:length]
                    raw=self.tok.decode(ids,skip_special_tokens=False)
                    # Strip a terminal EOS before computing the answer.
                    content=ids[:-1] if ids and ids[-1] in self.stops else ids
                    answer=self.tok.decode(content,skip_special_tokens=True).strip() if content else ''
                    truncated=int(length==total and ids[-1] not in self.stops)
                    answers[h]=answer
                    self.db.execute('insert into calls values(?,?,?,?,?,?,?,?,?)',(h,rendered[h],raw,answer,n,length,total,truncated,phase))
                    bad=not answer or (phase=='english' and not study.english_ok(answer))
                    self.consecutive_bad=self.consecutive_bad+1 if bad else 0
            self.n_calls+=len(hs)
            at+=len(hs)
            now=time.monotonic()
            if now-self.last_feedback>=8 or at==len(todo):
                progress(phase=self.label+' · '+phase,round=self.round,calls=self.n_calls,checkpoints=self.total_rounds,phase_completed=at,phase_needed=len(todo),batch=self.batch)
                self.last_feedback=now
            if now-self.last_backup>=60:self.checkpoint()
            if self.guard and self.consecutive_bad>=32:
                self.checkpoint()
                raise RuntimeError('32 consecutive empty or rejected replies in '+phase+'. All real outputs are saved. Inspect the snapshot before spending more credits. Set FORMAT_GUARD=False to resume these exact tasks.')
        with self.db:self.db.executemany('insert or ignore into links values(?,?)',keys.items())
        if todo and phase!='writer':self.checkpoint()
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
    assert label in study.NEW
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
            assert all(saved[n]==v for n,v in t.items()) and len(saved["trace"])<=t["rounds"]
            reader.total_rounds+=len(saved["trace"])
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
        reader.round=i
        print("Round",i,"of 6,",len(active),"trajectories due",flush=True)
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
        reader.db.commit()
        for k,a in active.items():
            v=labels.get(k,"I");x=lean.get(k,"")
            n=reader.count(a["mem"])
            assert a["t"]["arm"]=="Copy" or n<=a["t"]["b"]
            a["saved"]["trace"].append(dict(round=i,input=a["current"],memory=a["mem"],tokens=n,english=english.get(k,""),lean=x,validity=v))
            if v=="typed":a["current"]=judge.clean(x)
            study.save(a["path"],a["saved"])
        reader.total_rounds+=len(active)
        reader.checkpoint()
        progress(phase="Round saved",round=i,calls=reader.n_calls,checkpoints=reader.total_rounds)
        print(f"{label} completed round {i} on {len(active)} trajectories",flush=True)
    assert reader.total_rounds==sum(t["rounds"] for t in jobs)
    reader.db.commit()
    study.save(root/(label+"-done.json"),{"trajectories":len(jobs),"calls":reader.db.execute("select count(*) from calls").fetchone()[0]})
    reader.db.close()
    snapshot("generated")
    progress(phase="Generated",calls=reader.n_calls,checkpoints=reader.total_rounds)

if __name__=="__main__":main(sys.argv[1],Path(sys.argv[2]),Path(sys.argv[3]))

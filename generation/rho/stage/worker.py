"""Isolated Rho-Math rerun with answer-boundary correction."""
from pathlib import Path
import sys,os,sqlite3,random,hashlib,json,time,subprocess,shutil,gc
from contextlib import closing
import transformers,tokenizers
from transformers import AutoTokenizer,AutoConfig
import stop_rules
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
        self.db.execute("create table if not exists stops(hash text primary key,reason text)")
        self.db.commit()
        self.selector=json.loads((assets/'frozen_rankings.json').read_bytes())
        self.grade_cache={}
        self.last_backup=time.monotonic()
        self.last_feedback=0
        self.round=0
        self.batch=int(os.environ.get('QM_BATCH','32'))
        assert self.batch in (1,2,4,8,16,32)
        self.tok=get_tokenizer(label)
        self.stops=[self.tok.eos_token_id]
        self.checked_outputs=0
        self.n_calls=self.db.execute('select count(*) from calls').fetchone()[0]
        self.total_rounds=0
        self.guard=os.environ.get('QM_GUARD','1')=='1'
        self.consecutive_bad=0
        self.last_phase=None
    def checkpoint(self):
        self.db.commit()
        snapshot('generation')
        self.last_backup=time.monotonic()
    def count(self,x):return len(self.tok.encode(x,add_special_tokens=False))
    def infer(self,prompts,total):
        from storage import remote,ID
        tokens,lens,meta=remote(self.tok,'gpu',prompts,total)
        path=self.root/'rho-environment.json'
        history=json.loads(path.read_bytes()) if path.exists() else []
        history.append(dict(**meta,lean=subprocess.check_output(['lean','--version'],text=True).strip(),
                            utc=time.strftime('%Y-%m-%dT%H:%M:%SZ',time.gmtime())))
        study.save(path,history)
        study.save(self.root/'rho-runtime.json',dict(stops=self.stops,stop_policy='line_header_v1',
             kit_sha256=ID,attention='sdpa',decoding='greedy',dtype='BF16',initial_batch=self.batch,
             prompt_style='plain question completion'))
        return tokens,lens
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
            tokens,lengths=self.infer([rendered[h] for h in hs],total)
            with self.db:
                for h,ids,n in zip(hs,tokens,lengths,strict=True):
                    raw,answer,why,length,truncated=stop_rules.decode_row(self.tok,ids,total)
                    self.db.execute("insert into stops values(?,?)",(h,why))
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
            if self.guard and self.consecutive_bad>=32 and phase not in ('english_retry','lean_retry'):
                self.checkpoint()
                raise RuntimeError('32 consecutive empty or rejected replies in '+phase+'. All real outputs are saved. Inspect the snapshot before spending more credits. ')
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
    # The eight model-written memories are independent. Collect before launching their common batch.
    pending={}
    for t in jobs:
        if t['arm']!='SCH_state':continue
        def collect(instruction,payload):
            pending[t['key']+'/writer']=instruction+chr(10)*2+payload
            return 'A'
        study.record(ordinary[t['sid']],t,reader.count,encoders,collect,reader.selector)
    reader.generate(pending,'writer',96)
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

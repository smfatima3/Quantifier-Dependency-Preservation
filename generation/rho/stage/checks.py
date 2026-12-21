"""Coverage, integrity, per-model outcome summaries and the separate sensitivity analysis."""
import json,csv,sys,os,sqlite3,collections,shutil,subprocess,zipfile,time
from pathlib import Path
from contextlib import closing
import study,judge
from storage import RUN,STORE,BASE,ID,progress,snapshot,publish,digest_file
assets=BASE/'assets'
reference=BASE/'reference'
out=RUN/'analysis'
audit=RUN/'diagnostics'
def load(p):return json.loads(p.read_bytes())
def rows(p):
    with p.open(encoding='utf8',newline='') as f:return list(csv.DictReader(f))
def record(t):return load(RUN/(t['model']+'-records')/(t['key'].replace('/','_')+'.json'))
def design():
    bank=load(assets/'bank.json')
    scores=load(assets/'frozen_rankings.json')
    for s in bank['core'][:16]:
        got=scores[s['id']]
        h=study.digest(json.dumps(s['facts'],ensure_ascii=False,sort_keys=True,separators=(',',':')).encode())
        assert got['facts_sha256']==h and len(s['facts'])==len(got['scores'])
        assert len(got['word_zipf'])==len(' '.join(f[2] for f in s['facts']).split())
    plan=study.make_plan(bank,'moderate')
    assert set(plan['models'])==set(study.FROZEN+study.NEW)
    for label in plan['models']:
        tasks=[t for t in plan['tasks'] if t['model']==label]
        assert len(tasks)==494 and sum(t['rounds'] for t in tasks)==1468
        assert collections.Counter(t['arm'] for t in tasks if t['arm'] in study.BASELINES)==dict.fromkeys(study.BASELINES,16)
    path=RUN/'plan.json'
    if path.exists():assert load(path)==json.loads(json.dumps(plan))
    else:study.save(path,plan)
    study.save(RUN/'design.json',dict(id=ID,scope='moderate',generated_models=["rho"],frozen_models=["qwen","internlm","deepseek"],
        english_filter='First-pass English and its retry reject fenced code. All original Qwen decisions agree.',
        writer=96,english=112,lean=160,update=80,rounds='one direct/scaffold, two injected, six natural/transfer',
        decoding='greedy',memory_caps=[32,64,128],reference_exception='Copy',retry_limit=1))
    return plan

def verify(label):
    tasks=[t for t in load(RUN/'plan.json')['tasks'] if t['model']==label]
    done=RUN/(label+'-done.json')
    marker=load(done)
    dbfile=RUN/(label+'.sqlite')
    assert dbfile.is_file()
    with closing(sqlite3.connect(dbfile)) as db:
        assert db.execute('PRAGMA integrity_check').fetchall()==[('ok',)]
        calls={h:(ans,ph) for h,ans,ph in db.execute('select hash,answer,phase from calls')}
        requests=dict(db.execute('select key,hash from links'))
        assert set(calls)==set(requests.values()),'Inconsistent ledger'
        assert marker==dict(trajectories=len(tasks),calls=len(calls))
        for h,prompt,limit in db.execute('select hash,prompt,limit_tokens from calls'):
            assert study.digest((str(limit)+'\n'+prompt).encode())==h
        phases=[dict(model=label,phase=ph,unique_calls=n,reached_limit=cap,empty_answers=empty,generated_tokens=tokens)
                for ph,n,cap,empty,tokens in db.execute("select phase,count(*),sum(truncated),sum(answer=''),sum(output_tokens) from calls group by phase")]
    assert len(tasks)==494 and len(list((RUN/(label+'-records')).glob('*.json')))==len(tasks)
    counts=collections.Counter()
    used=set()
    def get(key):
        assert key in requests,key
        v,ph=calls[requests[key]]
        assert key.endswith('/'+ph) or {key.split('/')[-1],ph} in ({'english_retry','english'},{'lean_retry','lean'})
        used.add(key)
        return v
    for t in tasks:
        rec=record(t)
        k=t['key']
        assert all(rec[n]==v for n,v in t.items()) and len(rec['trace'])==t['rounds'],k
        if t['arm']=='SCH_state':
            assert get(k+'/writer')==rec['metadata']['writer_text']
        for i,r in enumerate(rec['trace'],1):
            assert r['round']==i and (t['arm']=='Copy' or r['tokens']<=t['b'])
            prefix=k+f'/{i}/'
            if i>1 and t['condition']=='rolling':get(prefix+'update')
            go=True
            if t['block'] not in ['direct','scaffold']:
                eng=get(prefix+'english')
                if not study.english_ok(eng):eng=get(prefix+'english_retry')
                assert eng==r['english']
                go=study.english_ok(eng)
            if go:
                val=get(prefix+'lean')
                if prefix+'lean_retry' in requests:val=get(prefix+'lean_retry')
                assert r['lean']==val
                counts['nonempty_lean' if val else 'empty_lean']+=1
            else:
                assert r['lean']=='' and r['validity']=='I'
                counts['lean_skipped']+=1
            counts['typed']+=r['validity']=='typed'
            counts['checkpoints']+=1
            counts['header_only_memory']+=r['memory'].strip()=='Memory:'
    assert counts['checkpoints']==1468 and used==requests.keys()
    obj=dict(model=label,trajectories=len(tasks),unique_calls=len(calls),requests=len(requests),**counts)
    print('Verified',label,json.dumps(obj),flush=True)
    return obj,phases


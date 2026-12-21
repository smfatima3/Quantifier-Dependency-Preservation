"""CPU inference checks and separate Rho-Math moderate rerun."""
import os,sys,json,sqlite3,subprocess,hashlib,time
from pathlib import Path
from contextlib import closing
os.chdir(Path(__file__).resolve().parent)
from storage import BASE,STORE,RUN,SPEC,ID,remote,snapshot
import worker,checks,study,judge,encoders,stop_rules
assets=BASE/'assets'
def preflight():
    assert __debug__
    version=subprocess.check_output(['lean','--version'],text=True).strip()
    assert 'version 4.19.0,' in version,version
    taskset=checks.design()['tasks']
    worker.verify_inputs('rho',RUN,assets)
    tasks=[t for t in taskset if t['model']=='rho']
    print('Rho tasks',len(tasks),sum(t['rounds'] for t in tasks),'checkpoints',flush=True)
    assert all((RUN/f'{n}.sqlite').exists() is False for n in ('qwen','internlm','deepseek'))
    assert (BASE/'stop_rules.py').read_bytes()==(BASE.parent/'space/stop_rules.py').read_bytes()
    for f in (assets/'tokenizers/rho').iterdir():
        if f.is_file():assert hashlib.sha256(f.read_bytes()).hexdigest()==SPEC['files'][f.name]
    return tasks,version
def cpu(tasks,version):
    state=checks.load(STORE/'state.json')
    assert state['kit']==ID and not state.get('zero_requested')
    tok=worker.get_tokenizer('rho')
    bank={s['id']:s for s in checks.load(assets/'bank.json')['core']}
    sel=checks.load(assets/'frozen_rankings.json')
    def choose(sid,arm):
        return next(t for t in tasks if t['sid']==sid and t['arm']==arm and t['b']==64 and
            (t['block'],t['condition'])==(('scaffold','memory') if arm=='Copy' else ('budget','natural')))
    copies=[choose(n,'Copy') for n in ('h04','h05')]
    core=[choose('h00',a) for a in ('D','E')]
    report=dict(kit_sha256=ID,commit=state['commit'],lean=version,checks=[],passed=False)
    def batch(items,phase,cap,inputs=None):
        req=[]
        for j,t in enumerate(items):
            s=bank[t['sid']]
            mem,_=study.record(s,t,lambda v:len(tok.encode(v,add_special_tokens=False)),encoders,None,sel)
            inst=study.DIRECT+'\n'+study.scaffold(s) if phase=='copy' else (study.EN if phase=='english' else study.BACK)
            body=study.prompt(t,s,mem,inst,study.initial(s,t) if inputs is None else inputs[j])
            req.append(worker.render('rho',tok,body))
        cache=STORE/('live_cpu_'+phase+'.json')
        digest=study.digest(json.dumps([ID,state['commit'],req,cap]).encode())
        if not cache.exists():
            print('Running real CPU inference for',phase,flush=True)
            rows,lens,meta=remote(tok,'cpu',req,cap)
            study.save(cache,dict(digest=digest,rows=rows,lens=lens,meta=meta))
        data=checks.load(cache)
        assert data['digest']==digest and data['meta']['device']=='cpu' and data['meta']['weights_sha_verified']
        out=[]
        for t,p,ids in zip(items,req,data['rows'],strict=True):
            raw,answer,why,n,trunc=stop_rules.decode_row(tok,ids,cap)
            assert why!='other' and not stop_rules.split_reply(answer)[1]
            s=bank[t['sid']]
            if phase=='english':
                test=study.english_ok(answer)
            else:
                x=judge.clean(answer)
                test=bool(x and judge.admitted(x,s) and judge.batch([judge.defs(s,x)])==['ok'])
            row=dict(phase=phase,key=t['key'],prompt_sha256=study.digest(p.encode()),raw=raw,answer=answer,stop=why,tokens=n,format_pass=test,meta=data['meta'])
            report['checks'].append(row);out.append(row)
            print(t['sid'],t['arm'],phase,why,n,'format pass',test,flush=True)
        study.save(STORE/'cpu.json',report)
        return out
    copy=batch(copies,'copy',160)
    eng=batch(core,'english',112)
    accepted=[(t,r['answer']) for t,r in zip(core,eng) if r['format_pass']]
    back=batch([t for t,a in accepted],'back',160,[a for t,a in accepted]) if accepted else []
    report['criteria']=dict(full_source_typechecks=any(r['format_pass'] for r in copy),
        english_reaches_lean=any(r['answer'] for r in back),
        stopped_at_least_once=any(r['stop'].startswith('header/') for r in report['checks']),
        no_repeated_headers=all(not stop_rules.HEADER.search(r['answer']) for r in report['checks']))
    report['passed']=all(report['criteria'].values())
    study.save(STORE/'cpu.json',report)
    print('Live CPU gate',report['criteria'],flush=True)
    if not report['passed']:raise RuntimeError('CPU gate failed. GPU blocked.')
def gpu():
    state=checks.load(STORE/'state.json')
    raw=(STORE/'cpu.json').read_bytes()
    cpu=json.loads(raw)
    assert state['zero_requested'] and state['cpu_sha256']==study.digest(raw)
    assert cpu['passed'] is True and cpu['kit_sha256']==state['kit']==ID and cpu['commit']==state['commit']
    assert all(cpu['criteria'].values())
    worker.main('rho',RUN,assets)
    obj,phases=checks.verify('rho')
    with closing(sqlite3.connect(RUN/'rho.sqlite')) as c:
        assert c.execute('select count(*) from stops').fetchone()[0]==obj['unique_calls']
        for raw,answer,why in c.execute('select raw,answer,reason from calls join stops using(hash)'):
            assert not stop_rules.HEADER.search(answer) and why!='other'
    study.save(RUN/'audit.json',dict(coverage=obj,phases=phases,kit=ID))
    snapshot('verified')
if __name__=='__main__':
    kind=sys.argv[1]
    tasks,version=preflight()
    if kind=='cpu':cpu(tasks,version)
    elif kind=='gpu':gpu()
    elif kind!='check':raise ValueError(kind)

"""Coverage, integrity, per-model outcome summaries and the separate sensitivity analysis."""
import json,csv,sys,os,sqlite3,collections,shutil,subprocess,zipfile,time
from pathlib import Path
from contextlib import closing
import study,judge,report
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
    plan=study.make_plan(bank,'full')
    assert set(plan['models'])=={'internlm','qwen'}
    for label in plan['models']:
        tasks=[t for t in plan['tasks'] if t['model']==label]
        assert len(tasks)==1116 and sum(t['rounds'] for t in tasks)==2984
        assert collections.Counter(t['arm'] for t in tasks if t['arm'] in study.BASELINES)==dict.fromkeys(study.BASELINES,32)
    path=RUN/'plan.json'
    if path.exists():assert load(path)==json.loads(json.dumps(plan))
    else:study.save(path,plan)
    study.save(RUN/'design.json',dict(id=ID,scope='full',generated_model='internlm',frozen_model='qwen',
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
    assert len(tasks)==1116 and len(list((RUN/(label+'-records')).glob('*.json')))==len(tasks)
    counts=collections.Counter()
    used=set()
    def get(key):
        assert key in requests,key
        v,ph=calls[requests[key]]
        assert key.endswith('/'+ph)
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
    assert counts['checkpoints']==2984 and used==requests.keys()
    obj=dict(model=label,trajectories=len(tasks),unique_calls=len(calls),requests=len(requests),**counts)
    print('Verified',label,json.dumps(obj),flush=True)
    return obj,phases

def diagnostics():
    audit.mkdir(exist_ok=True)
    summary=[];phases=[]
    for model in ('qwen','internlm'):
        a,b=verify(model);summary.append(a);phases+=b
    for s in summary:
        for k in ('nonempty_lean','empty_lean','lean_skipped','typed','header_only_memory'):s.setdefault(k,0)
    report.write_table(audit/'coverage.csv',summary)
    report.write_table(audit/'calls_by_phase.csv',phases)
    mem=collections.defaultdict(dict)
    for t in load(RUN/'plan.json')['tasks']:
        if t['block']=='budget' and t['b']==64:
            mem[(t['model'],t['sid'],t['condition'])][t['arm']]=record(t)['initial_mem']
    overlap=[]
    for (m,s,c),arms in sorted(mem.items()):
        assert len(arms)==7
        overlap.append(dict(model=m,sid=s,condition=c,distinct_memories=len(set(arms.values())),
            identical_english_three_extractors=int(len({arms[a] for a in ['E','TC_ordered','EffComp_retrained','Frequency']})==1),
            empty_state=int(arms['SCH_state'].strip()=='Memory:')))
    report.write_table(audit/'memory_overlap.csv',overlap)

def finish():
    totals=load(out/'complete.json')
    assert totals['trajectories']==2232 and totals['checkpoints']==5968
    tab=rows(out/'checkpoints.csv')
    assert len(tab)==5968 and len(rows(out/'trajectories.csv'))==2232
    assert len(rows(out/'paired.csv'))==184 and len(rows(out/'group_summary.csv'))==114
    previous={(r['key'],r['round']):r for r in rows(reference/'qwen_checkpoints.csv')}
    for r in tab:
        if r['model']=='qwen':
            assert previous.pop((r['key'],r['round']))==r,'Frozen Qwen mismatch'
    assert not previous
    extra=load(reference/'posthoc.json')
    bank=load(assets/'bank.json')
    base={s['id']:s for s in bank['core']+bank['external']}
    alt={s['id']:s for s in bank['renamed']}
    indices={}
    for t in load(RUN/'plan.json')['tasks']:
        s=(alt if t['variant']=='names' else base)[t['sid']]
        for row in record(t)['trace']:
            if row['validity']=='typed':
                defs=judge.defs(s,judge.clean(row['lean']))
                indices[(t['key'],str(row['round']))]=study.digest(defs.encode())
    for v in extra.values():
        h=v['certificate']
        data=(reference/'additional_proofs'/(h+'.lean')).read_bytes()
        assert study.digest(data)==h and data.decode().startswith(judge.PRE)
        assert judge.batch([data.decode()[len(judge.PRE):]])==['ok']
    by=collections.defaultdict(list)
    detail=[]
    for r in tab:
        h=indices.get((r['key'],r['round']))
        change=extra.get(h) if r['whole']=='U' else None
        value=change['label'] if change else r['whole']
        if change:detail.append(dict(key=r['key'],round=r['round'],primary=r['whole'],sensitivity=value,additional_cert=change['certificate']))
        by[r['key']].append(value)
    if detail:report.write_table(audit/'additional_decisions.csv',detail)
    keys=('model','block','b','variant','condition','arm')
    groups=collections.Counter()
    for t in rows(out/'trajectories.csv'):
        labs=by[t['key']]
        ok=('F' in labs) if t['condition']=='injected' else set(labs)=={'F'}
        groups[tuple(t[n] for n in keys)]+=int(ok)
    comparison=[]
    for r in rows(out/'group_summary.csv'):
        metric='any_F' if r['condition']=='injected' else 'all_F'
        comparison.append({k:r[k] for k in keys}|dict(sources=r['sources'],metric=metric,verified_primary=r[metric],
                posthoc_sensitivity=groups[tuple(r[n] for n in keys)],median_memory_tokens=r['median_record_tokens'],
                F=r['F'],W=r['W'],U=r['U'],I=r['I']))
    ref={(r['block'],r['b'],r['variant'],r['condition'],r['arm']):r for r in rows(reference/'qwen_comparison.csv')}
    for r in comparison:
        if r['model']=='qwen':
            prior=ref[r['block'],r['b'],r['variant'],r['condition'],r['arm']]
            assert r['verified_primary']==prior['primary'] and str(r['posthoc_sensitivity'])==prior['with_additional_proofs']
    report.write_table(out/'comparison.csv',comparison)
    study.save(out/'checked.json',dict(design=ID,qwen_primary_matches=2984,groups=len(comparison),paired=184,claims='No overall superiority established. Report outcomes by block, arm and model.'))
    snapshot('complete')
    print('Grade and export checks passed.',flush=True)

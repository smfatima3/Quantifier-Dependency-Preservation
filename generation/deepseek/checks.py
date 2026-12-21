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
    plan=study.make_plan(bank,'moderate')
    assert set(plan['models'])==set(study.FROZEN+study.NEW)
    for label in plan['models']:
        tasks=[t for t in plan['tasks'] if t['model']==label]
        assert len(tasks)==494 and sum(t['rounds'] for t in tasks)==1468
        assert collections.Counter(t['arm'] for t in tasks if t['arm'] in study.BASELINES)==dict.fromkeys(study.BASELINES,16)
    path=RUN/'plan.json'
    if path.exists():assert load(path)==json.loads(json.dumps(plan))
    else:study.save(path,plan)
    study.save(RUN/'design.json',dict(id=ID,scope='moderate',generated_models=study.NEW,frozen_models=study.FROZEN,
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

def diagnostics():
    audit.mkdir(exist_ok=True)
    summary=[];phases=[]
    for model in study.MODELS:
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
    whole=load(out/'complete.json')
    primary=rows(out/'checkpoints.csv')
    sens=rows(out/'format_sensitivity.csv')
    traj=rows(out/'trajectories.csv')
    assert whole['trajectories']==len(traj)==1976 and whole['checkpoints']==len(primary)==len(sens)==5872
    assert len(rows(out/'paired.csv'))==368
    prior={(r['key'],r['round']):r for r in rows(reference/'primary.csv')}
    old_sens={(r['key'],r['round']):r['wrapper_score'] for r in rows(reference/'fence_check.csv')}
    post=collections.defaultdict(list)
    extracted=collections.Counter()
    for r,q in zip(primary,sens,strict=True):
        k=r['key'],r['round']
        assert k==(q['key'],q['round']) and r['whole']==q['primary']
        if r['model'] in study.FROZEN:
            assert prior.pop(k)==r,'Frozen primary data mismatch '+str(k)
            assert old_sens.pop(k)==q['wrapper_score'],'Extraction mismatch '+str(k)
        post[k[0]].append(q['wrapper_score'])
        extracted[k[0]]+=int(q['extracted'])
    assert not prior and not old_sens
    keys=('block','b','variant','condition','arm')
    grouped=collections.defaultdict(dict)
    for t in traj:
        k=tuple(t[f] for f in keys)
        byid=grouped[t['model'],k]
        assert t['sid'] not in byid
        metric='any_F' if t['condition']=='injected' else 'all_F'
        labels=post[t['key']]
        assert len(labels)==int(t['rounds'])
        ok='F' in labels if metric=='any_F' else set(labels)=={'F'}
        byid[t['sid']]=(int(t[metric]),int(ok),extracted[t['key']],labels)
    assert len(grouped)==228
    rows_out=[];sums={}
    for r in rows(out/'group_summary.csv'):
        key=tuple(r[k] for k in keys)
        group=grouped[r['model'],key]
        metric='any_F' if r['condition']=='injected' else 'all_F'
        a,b,n=[sum(v[i] for v in group.values()) for i in range(3)]
        assert len(group)==int(r['sources']) and a==int(r[metric])
        lab=collections.Counter(x for v in group.values() for x in v[3])
        row=r|dict(metric=metric,verified_primary=a,single_block=b,extracted=n,
                primary_percent=round(100*a/len(group),2),single_block_percent=round(100*b/len(group),2),
                **{'adjusted_'+x:lab[x] for x in 'FWUI'})
        rows_out.append(row);sums[r['model'],key]=row
    report.write_table(out/'comparison.csv',rows_out)
    paired=[];wide=[];directions=[]
    for k in sorted({k for m,k in grouped}):
        fixed=dict(zip(keys,k))
        N=len(grouped['qwen',k])
        assert all(set(grouped[m,k])==set(grouped['qwen',k]) for m in study.MODELS)
        wide.append(fixed|dict(n=N,metric=sums['qwen',k]['metric'])|{m+'_'+field:sums[m,k][field] for m in study.MODELS for field in ('verified_primary','single_block','U','I','median_record_tokens')})
        for j,score in enumerate(('primary','single_block')):
            for model in study.NEW:
                for ref in study.FROZEN:
                    a,b=grouped[model,k],grouped[ref,k]
                    c=collections.Counter((a[i][j],b[i][j]) for i in a)
                    paired.append(fixed|dict(score=score,model=model,reference=ref,n=N,both_succeed=c[1,1],new_only=c[1,0],
                        reference_only=c[0,1],both_nonpassing=c[0,0],same_outcome_pct=round(100*(c[1,1]+c[0,0])/N,2),
                        difference_pp=round(100*(c[1,0]-c[0,1])/N,2)))
            if k[-1]!='D':continue
            e=(*k[:-1],'E')
            result=dict(zip(keys[:-1],k[:-1]))|dict(score=score,n=N)
            for model in study.MODELS:
                a,b=grouped[model,k],grouped[model,e]
                assert set(a)==set(b)
                c=collections.Counter((a[s][j],b[s][j]) for s in a)
                gap=c[1,0]-c[0,1]
                result.update({model+'_D':c[1,0]+c[1,1],model+'_E':c[0,1]+c[1,1],
                    model+'_D_only':c[1,0],model+'_E_only':c[0,1],model+'_gap_pp':round(100*gap/N,2),
                    model+'_direction':'D>E' if gap>0 else 'D<E' if gap<0 else 'tie'})
            for m in study.NEW:
                for ref in study.FROZEN:
                    result[m+'_matches_'+ref]=int(result[m+'_direction']==result[ref+'_direction'])
            directions.append(result)
    assert len(wide)==57 and len(paired)==456 and len(directions)==38
    report.write_table(out/'replication.csv',wide)
    report.write_table(out/'source_agreement.csv',paired)
    report.write_table(out/'directions.csv',directions)
    study.save(out/'checked.json',dict(design=ID,reference_matches=2936,groups=len(rows_out),paired=368,compared_conditions=len(wide),
        interpretation='Direction matches are descriptive. Ties do not demonstrate equivalence.'))
    snapshot('complete')
    print('Original scores replicated on 2,936 matched checkpoints. All four models verified.',flush=True)

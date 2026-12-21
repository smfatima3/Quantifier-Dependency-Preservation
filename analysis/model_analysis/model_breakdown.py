"""Source-level and model-level audit of frozen Boolean outputs. Python >=3.10, standard library."""
import io,csv,zipfile,hashlib,sys,json
from pathlib import Path
from collections import Counter,defaultdict
if not __debug__:raise ValueError("Keep assertions enabled")
archive=Path(sys.argv[1]); out=Path(sys.argv[2]) if len(sys.argv)>2 else Path("results")
out.mkdir(parents=True,exist_ok=True)
assert hashlib.sha256(archive.read_bytes()).hexdigest()=="98a8ebc52fd004955a761ef8b4372324642408b95d5324ad0859d2221e25150a"
z=zipfile.ZipFile(archive)
def read(n):return list(csv.DictReader(io.StringIO(z.read(n+'.csv').decode('utf8'))))
def save(n,rows):
    with (out/(n+'.csv')).open('w',encoding='utf8',newline='') as f:
        writer=csv.DictWriter(f,fieldnames=list(rows[0]));writer.writeheader();writer.writerows(rows)
key=lambda r:(r['key'],r['round'])
allrows=read('evidence/all_checkpoints')
pr={key(r):r for r in read('probes/probes')}
items={r['item']:r for r in read('probes/items')}
rows=[];verdict={};models=['qwen','deepseek','rho','internlm']
for r in allrows:
    if r['block']=='transfer':
        assert r['dependency']=='NA'
        continue
    p=pr[key(r)]
    assert p['scope']==r['dependency'] and p['probe']==r['coordinate'] and p['whole']==r['whole']
    target=p['target']; item=p['item']
    assert target==items[p['gold']]['signature']
    if item:
        assert r['validity']=='typed' and r['proofs_only'] in ('F','W')
        assert items[item]['signature']==p['observed']
        assert r['coordinate']==('F' if p['observed']==target else 'W')
        assert r['coordinate']=='F' or r['proofs_only']=='W'
        assert r['dependency']=='U' or r['dependency']==r['coordinate']
        data=(p['gold'],p['observed'],r['proofs_only'])
        assert verdict.setdefault(item,data)==data
    else: assert r['validity']!='typed'
    rows.append(dict(**r,item=item,gold=p['gold'],target=target,observed=p['observed'],signature=('mixed' if len(set(target))>1 else 'all' if target[0]=='1' else 'none'),task=('roundtrip' if r['block'] in ['robustness','budget'] else 'reconstruction')))
assert len(rows)==5056 and len(verdict)==311
def tabulate(group):
    typed=[r for r in group if r['item']]
    x=dict(scheduled=len(group),sources=len({r['sid'] for r in group}),typed=len(typed))
    for label in ['dependency','coordinate','whole','proofs_only']:
        c=Counter(r[label] for r in group)
        for k in 'FWUI':x[label+'_'+k]=c[k]
    for unit,s in [('cp',typed),('distinct',list({r['item']:r for r in typed}.values()))]:
        a=Counter((r['coordinate'],r['proofs_only']) for r in s)
        assert a['W','F']==0
        diff=a['W','W']+a['F','W'];miss=a['F','W']
        x.update({unit+'_'+k:v for k,v in dict(n=len(s),equivalent=a['F','F'],different=diff,detected=a['W','W'],missed=miss,miss_pct=round(100*miss/diff,4) if diff else '').items()})
    x.update(scope_unknown_but_equivalent=sum(r['dependency']=='U' and r['proofs_only']=='F' for r in typed),
             scope_known=sum(r['dependency'] in ('F','W') for r in typed),
             scope_correct_and_equivalent=sum(r['dependency']==r['proofs_only']=='F' for r in typed),
             scope_known_mismatch=sum(r['dependency']=='W' for r in typed))
    assert x['cp_n']==x['typed']
    return x
groups=[];by_source=[];by_signature=[];loo=[]
for task in ['pooled','roundtrip','natural','injected','reconstruction','direct','scaffold','robustness','budget']:
    g=[r for r in rows if task=='pooled' or task in (r['task'],r['block'],r['condition'])]
    for m in ['pooled']+models:
        subset=[r for r in g if m in ('pooled',r['model'])]
        groups.append(dict(task=task,model=m,**tabulate(subset)))
        for sign in ('all','none','mixed'):
            by_signature.append(dict(task=task,model=m,permission=sign,**tabulate([r for r in subset if r['signature']==sign])))
    for sid in sorted({r['sid'] for r in g}):
        by_source.append(dict(task=task,source=sid,**tabulate([r for r in g if r['sid']==sid])))
        loo.append(dict(task=task,omitted=sid,**tabulate([r for r in g if r['sid']!=sid])))
save('model_by_task',groups);save('source_by_task',by_source);save('leave_one_source_out',loo);save('by_signature',by_signature)
byitem=[]
for i in sorted(verdict,key=int):
    g=[r for r in rows if r['item']==i];r=g[0]
    byitem.append(dict(item=i,source=r['sid'],variant=items[i]['variant'],gold=r['gold'],formula=items[r['gold']]['expression'],candidate=items[i]['expression'],target=r['target'],candidate_bits=r['observed'],coordinate=r['coordinate'],whole_extended=r['proofs_only'],models=' '.join(sorted({s['model'] for s in g})),tasks=' '.join(sorted({s['task'] for s in g})),occurrences=len(g),first_key=r['key'],first_round=r['round'],proof=r['cert'] or 'Supplement.lean:'+r['proof']))
save('distinct_items',byitem)
for g in groups[:15]:print(g['task'],g['model'],*[g[x] for x in ['scheduled','typed','dependency_F','dependency_W','scope_known','proofs_only_F','proofs_only_W','cp_missed','distinct_n','distinct_different','distinct_missed']])
for t in ('pooled','roundtrip'):
    sub=[r for r in loo if r['task']==t]
    print(t,'leave out source range',min(r['distinct_miss_pct'] for r in sub),max(r['distinct_miss_pct'] for r in sub))
    print([(r['source'],r['distinct_missed'],r['distinct_different']) for r in by_source if r['task']==t])

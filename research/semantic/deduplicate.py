"""Full semantic deduplication on the pinned Boolean translation archive."""
from collections import defaultdict
from pathlib import Path
from itertools import combinations
import csv, json, io, hashlib, sys, zipfile
from engine import Semantics, evaluate
from export import archived

BASE = Path(__file__).resolve().parent


def read(path):
    with path.open(encoding='utf8') as f:
        return list(csv.DictReader(f))


def write(out,name,rows):
    with (out/(name+'.csv')).open('w',encoding='utf8',newline='') as f:
        w = csv.DictWriter(f, list(rows[0]))
        w.writeheader()
        w.writerows(rows)


def classify(analysis, out):
    archive = analysis/'data/Quantifier_memory_revision.zip'
    defs = archived(archive)
    with zipfile.ZipFile(archive) as z:
        probe_rows = list(csv.DictReader(io.StringIO(z.read('probes/probes.csv').decode())))
    asts = json.loads((BASE/'asts.json').read_text(encoding='utf8'))
    allrows = read(analysis/'model_analysis/results/distinct_items.csv')
    groups = defaultdict(list)
    membership = defaultdict(set)
    for r in allrows:
        assert defs[int(r['item'])].endswith(' := ('+r['candidate']+')')
        groups[r['gold']].append(r)
    assert len(groups)==16 and len(allrows)==311
    for p in probe_rows:
        i = p['item']
        if not i:
            continue
        model,block,*_,condition = p['key'].split('/')
        tasks = ['pooled',block]
        if block in ('budget','robustness'):
            assert condition in ('natural','injected')
            tasks += ['roundtrip',condition]
        else:
            assert block in ('direct','scaffold')
            tasks += ['reconstruction']
        for key in tasks:
            membership[(key,'pooled')].add(i)
            membership[(key,model)].add(i)
    assert {r['item'] for r in allrows} == membership[('pooled','pooled')]
    mapped,classes,separators = [],[],[]
    for gold in sorted(groups,key=int):
        group = groups[gold]
        g = next(r for r in group if r['item']==gold)
        source = g['source']
        m = len(g['target'])
        negative = '¬' in g['formula']
        has_s = 'S ' in g['formula']
        first = not negative and not has_s
        assert all((r['source'],r['variant'],r['formula'],r['target']) ==
                   (source,g['variant'],g['formula'],g['target']) for r in group)
        sem = Semantics(m,first,has_s,max_nodes=1000000,max_steps=10000000)
        roots = {}
        for r in group:
            i = r['item']
            try:
                roots[i]=sem.root(asts[i])
            except Exception:
                print('Problematic item',i,r['candidate'],flush=True)
                raise
        buckets = defaultdict(list)
        for r in group:
            i = r['item']
            u = roots[i]
            assert (u==roots[gold]) == (r['whole_extended']=='F'), i
            assert sem.coordinate(u,negative)==r['candidate_bits'],i
            assert (r['candidate_bits']==g['target']) == (r['coordinate']=='F'),i
            buckets[u].append(i)
        rep = {u:min(ids,key=int) for u,ids in buckets.items()}
        for u,ids in buckets.items():
            classes.append(dict(gold=gold,source=source,variant=g['variant'],representative=rep[u],
                                items=' '.join(ids),size=len(ids),
                                satisfying=sem.bdd.count(u,sem.n),interpretations=2**sem.n,
                                coordinate=sem.coordinate(u,negative),constants=sem.constants(u)))
        for r in group:
            i = r['item']
            u = roots[i]
            mapped.append(dict(item=i,gold=gold,source=source,variant=g['variant'],representative=rep[u],
                equivalent=int(u==roots[gold]),coordinate=r['candidate_bits'],target=r['target'],
                missed=int(u!=roots[gold] and r['candidate_bits']==r['target']),
                gold_extra=sem.constants(roots[gold]),candidate_extra=sem.constants(u),
                residual=int(u!=roots[gold] and r['candidate_bits']==r['target']
                             and sem.constants(roots[gold])==sem.constants(u)),
                candidate=r['candidate']))
        for u,v in combinations(buckets,2):
            witness = sem.difference(u,v)
            for root,side in [(u,'gold_truth'),(v,'candidate_truth')]:
                assert evaluate(asts[rep[root]],m,has_s,witness['R'],witness['S'])==witness[side]
            separators.append(dict(gold=gold,source=source,variant=g['variant'],left=rep[u],
                right=rep[v],R=witness['R'],S=witness['S'],
                left_value=witness['gold_truth'],right_value=witness['candidate_truth']))
        print('Source',gold,'items',len(group),'classes',len(buckets),'nodes',len(sem.bdd.nodes),flush=True)
        sem.close()
    mapped.sort(key=lambda r:int(r['item']))
    constants = read(analysis/'model_analysis/results/constant_tests.csv')
    assert len(constants)==32
    table = {r['item']:r for r in mapped}
    for r in constants:
        item = table[r['item']]
        assert item['gold_extra']==r['gold_bits'] and item['candidate_extra']==r['candidate_bits_extra']
    summary = []
    for (task,model), members in sorted(membership.items()):
        subset = [r for r in mapped if r['item'] in members]
        for by in ('item','representative'):
            rows = list({r[by]:r for r in subset}.values())
            different = sum(1-r['equivalent'] for r in rows)
            missed = sum(r['missed'] for r in rows)
            residual = sum(r['residual'] for r in rows)
            s = dict(task=task,model=model,grouping='syntax' if by=='item' else 'semantics',
                     items=len(rows),different=different,missed=missed,residual=residual,
                     miss_pct=round(100*missed/different,2) if different else '',
                     residual_pct=round(100*residual/different,2) if different else '')
            summary.append(s)
            if model=='pooled':
                print(s)
    src=read(analysis/'model_analysis/results/model_by_task.csv')
    for row in summary:
        if row['grouping']=='syntax':
            r=next(t for t in src if (t['task'],t['model'])==(row['task'],row['model']))
            for k in ('different','missed','n'):
                assert row['items' if k=='n' else k] == int(r['distinct_'+k])
    out.mkdir(parents=True,exist_ok=True)
    for name,rows in [('assignment',mapped),('classes',classes),('separators',separators),('sensitivity',summary)]:
        write(out,name,rows)
    print(len(classes),'semantic classes;',len(separators),'verified pairwise separators')


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError("Enable assertions")
    classify(Path(sys.argv[1]),Path(sys.argv[2]) if len(sys.argv)>2 else BASE/'results')

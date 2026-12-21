"""Verify the control memory overlap using the corrected four-model archive."""
from collections import defaultdict
from hashlib import sha256
from pathlib import Path
from statistics import median
import csv
import json
import sys
import zipfile

if not __debug__:
    raise ValueError("Enable assertions for this verification")
archive = Path(sys.argv[1])
dest = Path(sys.argv[2]) if len(sys.argv)>2 else Path(__file__).resolve().parent
dest.mkdir(parents=True,exist_ok=True)
assert sha256(archive.read_bytes()).hexdigest() == 'eed4e0043ad700cde51e5bcc3039c39743ce963b611fe9042ca8f5c30b10d398'
arms = ['D','E','Lean','TC_ordered','SCH_state','EffComp_retrained','Frequency']
extractors = ['TC_ordered','EffComp_retrained','Frequency']
groups=defaultdict(dict)
with zipfile.ZipFile(archive) as z:
    for name in z.namelist():
        if name.startswith('run/') and '_budget_' in name and name.endswith('_64_base_natural.json'):
            record = json.loads(z.read(name))
            wrong = json.loads(z.read(name.replace('_natural.json','_injected.json')))
            assert record['initial_mem']==wrong['initial_mem']
            assert all(t['memory']==record['initial_mem'] and t['tokens']<=64 for t in record['trace']+wrong['trace'])
            groups[record['model'],record['sid']][record['arm']]=record
assert len(groups)==32
details = []
for (model, sid), g in sorted(groups.items()):
    assert set(g)==set(arms)
    assert g['D']['metadata']['kept']==g['E']['metadata']['kept']
    all_ids=g['TC_ordered']['metadata']['all_ids']
    assert all(g[a]['metadata']['all_ids']==all_ids for a in [*extractors,'SCH_state'])
    texts={k:r['initial_mem'].encode('utf-8') for k,r in g.items()}
    row=dict(model=model, sid=sid, full_english=int(all_ids==g['E']['metadata']['kept']),
        literal_lean=int(g['Lean']['metadata']['literal_fit']),
        all_three_equal_E=int(all(texts[a]==texts['E'] for a in extractors)))
    for a in extractors:
        row[a+'_equal_E']=int(texts[a]==texts['E'])
    for a in arms:
        row[a+'_tokens']=g[a]['trace'][0]['tokens']
    details.append(row)
summary = []
for m in ['qwen','deepseek','rho','internlm']:
    rows = [r for r in details if r['model']==m]
    assert len(rows)==8
    totals=dict(model=m,n=len(rows))
    for k in list(rows[0])[2:]:
        if k.endswith('_tokens'):
            totals['median_'+k]=median(r[k] for r in rows)
        else:
            totals[k]=sum(r[k] for r in rows)
    summary.append(totals)
for n,data in [('control_details.csv',details),('control_summary.csv',summary)]:
    with (dest/n).open('w',encoding='utf8',newline='') as f:
        w=csv.DictWriter(f,fieldnames=list(data[0]))
        w.writeheader()
        w.writerows(data)
print((dest/'control_summary.csv').read_text(encoding='utf8'))

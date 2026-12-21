"""Publish the browser's input data and Lean examples from the archived results."""
import csv, hashlib, json, zipfile
from collections import Counter
from pathlib import Path

base = Path(__file__).resolve().parent
analysis = base / 'analysis'
site = base / 'docs'
site.mkdir(exist_ok=True)

def read(path):
    with (analysis / path).open(encoding="utf-8", newline="") as f:
        return list(csv.DictReader(f))

items = read('taxonomy/coded_cases.csv')
tests = {r['item']:r for r in read('model_analysis/results/constant_tests.csv')}
assert len(items) == len(tests) == 32
assert Counter(i['code'] for i in items) == dict(P=6,W=6,N=3,C=7,V=10)
assert sum(int(r['separated']) for r in tests.values()) == 20
archive = analysis / 'data/Quantifier_memory_revision.zip'
assert hashlib.sha256(archive.read_bytes()).hexdigest() == '98a8ebc52fd004955a761ef8b4372324642408b95d5324ad0859d2221e25150a'
with zipfile.ZipFile(archive) as z:
    paths = set(['Examples.lean','Permission.lean','ProbeBound.lean'])
    for row in items:
        t = tests[row['item']]
        assert row['gold'] == t['formula'] and row['candidate'] == t['candidate']
        assert row['signature'] == t['target'] == t['candidate_bits']
        paths.update(row[k] for k in ['difference_file','candidate_probes','gold_probes'])
        row.update({k:t[k] for k in ['candidate_bits_extra','gold_bits','separated','tasks']})
    for name in sorted(paths):
        assert name.endswith('.lean') and '..' not in name and not name.startswith('/')
        target = base / 'proofs' / name
        target.parent.mkdir(parents=True,exist_ok=True)
        target.write_bytes(z.read(name))
    for file in ['all_checkpoints.csv','all_conditions.csv']:
        (site.parent / 'results').mkdir(exist_ok=True)
        (site.parent / 'results' / file).write_bytes(z.read('evidence/' + file))
summary = read('model_analysis/results/model_by_task.csv')
data = {}
for task in ('roundtrip','natural','injected','reconstruction','pooled'):
    data[task] = {r['model']:{k:int(r[k]) for k in
        ('scheduled','typed','cp_equivalent','distinct_n','distinct_different','distinct_missed')}
        for r in summary if r['task'] == task}
    assert len(data[task]) == 5
assert data['roundtrip']['pooled']['distinct_missed'] == 22
assert data['pooled']['pooled']['distinct_different'] == 203
payload = json.dumps({'cases':items,'summary':data},ensure_ascii=False,indent=1)
(site/'results.js').write_text('const study = ' + payload + ';\n', encoding='utf-8',newline='\n')
print('Built',len(items),'case records and',len(paths),'browsable Lean files.')

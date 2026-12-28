"""Build the static explorer from the original and five-input evidence archives."""
import argparse, csv, hashlib, io, json, zipfile
from collections import Counter
from pathlib import Path

base = Path(__file__).resolve().parent
analysis = base / 'analysis'
site = base / 'docs'
site.mkdir(exist_ok=True)
parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument('--site-only', action='store_true',
                    help='Only refresh browser assets, leaving proofs/ and results/ alone.')
args = parser.parse_args()
if not __debug__:
    raise RuntimeError('Site generation requires assertions.')

def write_if_changed(path, data):
    if not path.exists() or path.read_bytes() != data:
        path.parent.mkdir(parents=True,exist_ok=True)
        path.write_bytes(data)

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
        if not args.site_only:
            write_if_changed(target, z.read(name))
        else:
            assert target.is_file(), target
    for file in ['all_checkpoints.csv','all_conditions.csv']:
        if not args.site_only:
            write_if_changed(site.parent / 'results' / file, z.read('evidence/' + file))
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
write_if_changed(site/'results.js', ('const study = ' + payload + ';\n').encode())
print('Built',len(items),'case records and',len(paths),'browsable Lean files.')

# The validation uses a distinct unit of analysis, one return per source and model.
name = 'QDP128_Results_and_Evidence.zip'
bundle = base / 'validation' / name
if not bundle.exists():
    bundle = base.parent / 'outputs' / name
with zipfile.ZipFile(bundle) as z:
    sums = {path:digest for digest,path in
            (line.split('  ', 1) for line in z.read('SHA256SUMS').decode().splitlines())}
    def checked(path):
        contents = z.read(path)
        assert hashlib.sha256(contents).hexdigest() == sums[path], path
        return contents
    def rows(path):
        return list(csv.DictReader(io.StringIO(checked(path).decode())))

    status = json.loads(checked('STATUS.json'))
    assert status['status'] == 'complete' and status['records'] == 1024
    outcomes = rows('run/analysis/cases.csv')
    primary = rows('zero/followup/primary.csv')
    assert len(outcomes) == len({(x['model'],x['id']) for x in outcomes}) == 512
    assert [r['model'] for r in primary] == ['qwen','deepseek','rho','internlm','micro']
    cases = []
    table = (site / 'index.html').read_text(encoding='utf8').split('<tbody id="validated">',1)[1].split('</tbody>',1)[0]
    labels = dict(qwen='Qwen',deepseek='DeepSeek',rho='Rho',internlm='InternLM',micro='Pooled')
    for model in primary:
        group = [r for r in outcomes if model['model'] in ('micro',r['model'])]
        accepted = [r for r in group if r['reader']=='strict' and r['label'] in ('equivalent','different')]
        errors = [r for r in accepted if r['label']=='different']
        assert all(r['certificate']=='1' for r in accepted)
        counts = (len(group),len(accepted),len(accepted)-len(errors),len(errors),
                  len(group)-len(accepted),sum(int(x['miss5']) for x in errors),sum(int(x['miss7']) for x in errors))
        assert counts == tuple(int(model[key]) for key in
            ('scheduled','adjudicated','equivalent','different','no_verdict','miss5','miss7'))
        title = labels[model['model']]
        line = f'<tr><th scope="row">{title}</th>' + ''.join(f'<td>{n}</td>' for n in counts[2:]) + '</tr>'
        assert line in table, f'Validation table needs an update for {title}'
    # The last group above is the pooled result. Fail if the prose would go stale.
    assert counts == (512,303,242,61,209,7,3)
    for r in errors:
        if r['miss5'] != '1':
            continue
        assert r['target'][:5] == r['observed'][:5]
        assert (r['target'] == r['observed']) == (r['miss7']=='1')
        key = r['model'] + '_' + r['id']
        assert key.replace('_','').isalnum()
        # These are the simple separating interpretations described in explore.js.
        assert r['R'] == {'v016':('0'*16 + '1'*16)*2, 'v032':('0'*31 + '1')*2}.get(r['id'],'0'*64)
        assert r['S'] == {'v122':'01','v095':'00','v120':'00'}.get(r['id'],'')
        file = key + '.lean'
        proof = checked('zero/probes/' + file)
        assert all(r[field] in proof.decode() for field in ('gold','candidate'))
        write_if_changed(site/'probes'/file, proof)
        case = {k:r[k] for k in ('id','model','form','gold','candidate','target','observed',
                                  'gold_truth','candidate_truth','R','S')}
        case['file'] = file
        case['english'] = json.loads(checked('run/calls/' + r['model'] + '/' + r['id'] + '-english.json'))['data']['answer']
        cases.append(case)
    assert {x['id'] for x in cases} == {'v052','v122','v095','v009','v016','v120','v032'}
    follow = base / 'validation' / 'followup'
    def follow_rows(name):
        with (follow / name).open(encoding='utf-8', newline='') as f:
            return list(csv.DictReader(f))
    uniform = {(x['model'], x['id']): x for x in follow_rows('uniform_pairs.csv')}
    grid = follow_rows('literal_cases.csv')
    assert len(uniform) == 7 and len(grid) == 168
    for case in cases:
        key = (case['model'], case['id'])
        tests = [x for x in grid if (x['model'], x['id']) == key]
        assert len({(x['argument'], x['guard']) for x in tests}) == 24
        assert int(uniform[key]['constants']) == (case['target'] != case['observed'])
        case['pairProbability'] = float(uniform[key]['pair_decimal'])
        case['projectionCount'] = sum(int(x['detected']) for x in tests)
    assert sum(x['projectionCount'] for x in cases) == 75
    payload = json.dumps({'cases':cases}, ensure_ascii=False, indent=1)
    write_if_changed(site/'validation.js', ('const validation = ' + payload + ';\n').encode())
    print('Verified',len(outcomes),'validation outcomes and exported',len(cases),'probe proofs.')

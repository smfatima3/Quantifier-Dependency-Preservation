"""Check the held-out bank against the archived project inputs, without executing them."""
from pathlib import Path
import zipfile,json,hashlib,collections,sys
def sha(x):return hashlib.sha256(x).hexdigest()
root=Path(__file__).resolve().parent
study=Path(sys.argv[1]) if len(sys.argv)>1 else root.parent
new=(root/'validation'/'bank.json').read_bytes()
rows=json.loads(new)
assert len(rows)==128 and len({(x['form'],x['bits']) for x in rows})==128
assert all(x['m']==5 for x in rows)
norm=lambda s:''.join(s.split())
items={norm(x['gold']) for x in rows}
assert len(items)==128
out=[]
for base in ['analysis/data','generation/archives']:
    for file in sorted((study/base).glob('*.zip')):
        with zipfile.ZipFile(file) as z:
            for name in z.namelist():
                if name.split('/')[-1]!='bank.json':continue
                raw=z.read(name);b=json.loads(raw)
                old=b['core']+b['renamed']
                universe=old+b['external']
                arities=collections.Counter(x['m'] for x in old)
                assert set(arities)<={3,4}
                overlap=sum(norm(x[k]) in items for x in universe for k in ('gold','wrong') if x.get(k))
                assert overlap==0
                out.append(dict(archive=file.name,member=name,bank_sha256=sha(raw),
                    core=len(b['core']),renamed=len(b['renamed']),external=len(b['external']),
                    boolean_arity_histogram=dict(arities),exact_overlap=overlap))
assert len(out)>=2
data=dict(new_bank=sha(new),new_count=128,permission_masks_per_form=32,prior_banks=out)
print(json.dumps(data,indent=2))
if '--save' in sys.argv:
    (root/'overlap.json').write_bytes((json.dumps(data,indent=2)+'\n').encode())

"""Rebuild and verify the analyses in a temporary directory. No model calls."""
import argparse,hashlib,os,shutil,subprocess,sys,tempfile,zipfile
from pathlib import Path
root=Path(__file__).resolve().parent
if not __debug__:raise RuntimeError("Enable assertions, omit -O.")
parser=argparse.ArgumentParser()
parser.add_argument('--tables-only',action='store_true',help='Skip Lean replays, including constant interpretation tests.')
opt=parser.parse_args()
env=dict(os.environ,PYTHONUTF8='1',PYTHONHASHSEED='0')
def run(*args,cwd=root,custom=env):
    print('Running',args[1] if args[0]==sys.executable else args[0],flush=True)
    subprocess.run(list(map(str,args)),cwd=cwd,env=custom,check=True)
def digest(p):return hashlib.sha256(p.read_bytes()).hexdigest()
a=root/'data/Quantifier_memory_revision.zip'
b=root/'data/math4-rho-corrected-2ee266b403e2.zip'
c=root/'data/quantifier-L4-0ea8b6a3e798-complete.zip'
for f,h in [(a,'98a8ebc52fd004955a761ef8b4372324642408b95d5324ad0859d2221e25150a'),
            (b,'eed4e0043ad700cde51e5bcc3039c39743ce963b611fe9042ca8f5c30b10d398'),
            (c,'35fcc50db3130dcd035850dd4a9440bc8bccdc2b43558d42cfb6971eb4ab3871')]:
    assert digest(f)==h,f.name
if (root/'SHA256SUMS').is_file():
    for line in (root/'SHA256SUMS').read_text(encoding='utf8').splitlines():
        h,n=line.split('  ',1)
        assert digest(root/n)==h,n
print('Verified input checksums.',flush=True)
with tempfile.TemporaryDirectory() as td:
    tmp=Path(td).resolve()
    stats=tmp/'statistics/results';tax=tmp/'taxonomy';models=tmp/'model_analysis/results';controls=tmp/'lit'
    def python(name,*args):run(sys.executable,root/name,*args)
    python('statistics/paired_stats.py',a,'--out',stats)
    python('taxonomy/taxonomy.py',a,'--out',tax)
    python('model_analysis/model_breakdown.py',a,models)
    python('lit/control_overlap.py',b,controls)
    if not opt.tables_only:
        v=subprocess.check_output(['lean','--version'],encoding='utf8')
        assert '4.19.0' in v,v
        print(v,flush=True)
        python('model_analysis/constant_tests.py',a,models)
    folders=[stats,tax,models,controls]
    n=0
    for folder in folders:
        for expected in sorted((root/folder.relative_to(tmp)).iterdir()):
            if expected.suffix not in ('.csv','.lean','.json'):continue
            if opt.tables_only and expected.name in ('ConstantChecks.lean','constant_tests.csv'):continue
            actual=folder/expected.name
            assert expected.read_text(encoding='utf8')==actual.read_text(encoding='utf8'),expected.name
            n+=1
    print('Compared',n,'regenerated files with the released tables and proof text.',flush=True)
    if not opt.tables_only:
        ext=tmp/'extension';ext.mkdir()
        for f in ('Permission.lean','Matrix.lean'):shutil.copyfile(root/'extension'/f,ext/f)
        leanenv=dict(env,LEAN_PATH=str(ext))
        run('lean','-o','Permission.olean','Permission.lean',cwd=ext,custom=leanenv)
        run('lean','Matrix.lean',cwd=ext,custom=leanenv)
        replay=tmp/'replay'
        with zipfile.ZipFile(a) as z:z.extractall(replay)
        run(sys.executable,'check_bundle.py',cwd=replay)
print('Table checks passed.' if opt.tables_only else 'CPU replication passed including Lean verification.',flush=True)

"""Rebuild from source in an empty directory. Only Lean 4.19.0 and Std are needed."""
import hashlib,os,shutil,sys,subprocess,tempfile,re
from pathlib import Path
root=Path(__file__).resolve().parent
modules='Permission ProbeBound Verification MultiWitness Identification Diagonal'.split()
targets={'Reference':'verify_iff verify_equivalence interior_optimum empty_optimum full_optimum zero_input_optimum',
'Multi':'single_iff entails_iff identify_iff equivalence_iff identification_optimum required_iff rectangle_iff characterization reference_upper diagonal_cover_lower diagonal_rectangle_lower diagonal_two_queries Square.diagonal_optimum'}
def build():
    lean=shutil.which('lean')
    if not lean:raise SystemExit('Lean 4.19.0 required.')
    ver=subprocess.check_output([lean,'--version'],encoding='utf8').strip()
    if 'version 4.19.0,' not in ver:raise SystemExit(ver)
    print(ver,flush=True)
    names=['WitnessPermission.'+k+'.'+n for k,ns in targets.items() for n in ns.split()]
    with tempfile.TemporaryDirectory() as tmp:
        d=Path(tmp)
        def run(*argv):
            proc=subprocess.run([lean,'-j1',*argv],env=dict(os.environ,LEAN_PATH=tmp),cwd=tmp,capture_output=True,encoding='utf8',timeout=300)
            msg=proc.stdout+proc.stderr
            if proc.returncode or 'sorry' in msg.lower():raise RuntimeError(msg)
            return msg
        for m in modules:
            name=m+'.lean'
            p=d/name
            shutil.copyfile(root/name,p)
            if re.search(r'(?m)^\s*(?:axiom|sorry|admit)\b',p.read_text('utf8')):raise ValueError(m)
            run('-o',m+'.olean',name)
            print('PASS',name,hashlib.sha256(p.read_bytes()).hexdigest(),flush=True)
        (d/'Audit.lean').write_text('import Diagonal\nimport Identification\n'+'\n'.join('#print axioms '+k for k in names)+'\n',encoding='utf8')
        msg=run('Audit.lean')
        print(msg)
        assert all(n in msg for n in names)
        for ax in re.findall(r'depends on axioms:\s*\[([^\]]*)\]',msg):
            assert set(a.strip() for a in ax.split(','))<={'propext','Classical.choice','Quot.sound'},ax
        print('PASS',len(names),'conclusions, only standard Lean axioms.')
if __name__=='__main__':
    if not __debug__:raise SystemExit('Do not disable assertions.')
    build()

"""Run two constant interpretation tests only on the residual verified differences.
Inputs are the original revision ZIP and a directory with distinct_items.csv.
No generated or archived tactics are executed. We use a pinned set of formula definitions.
"""
from pathlib import Path
import zipfile,csv,hashlib,sys,re,subprocess,json
from collections import Counter
if not __debug__:raise RuntimeError("Assertions must be active")
arc=Path(sys.argv[1]);d=Path(sys.argv[2])
assert hashlib.sha256(arc.read_bytes()).hexdigest()=='98a8ebc52fd004955a761ef8b4372324642408b95d5324ad0859d2221e25150a'
rows=list(csv.DictReader((d/'distinct_items.csv').open(encoding='utf8')))
cases=[r for r in rows if r['coordinate']=='F' and r['whole_extended']=='W']
assert len(cases)==32
ids=sorted({int(r[f]) for r in cases for f in ('item','gold')})
defs={}
with zipfile.ZipFile(arc) as z:
    for p in z.namelist():
        if not re.fullmatch('probes/Probes[0-9]+.lean',p):continue
        for line in z.read(p).decode().splitlines():
            if line.startswith('def item'):
                idx=int(line.split()[1][4:])
                if idx in ids:defs[idx]=line
assert set(defs)==set(ids)
begin=['import Std','set_option autoImplicit false','set_option linter.unusedVariables false']+[defs[i] for i in ids]
queries=[]
for i in ids:
    n=defs[i].split('Prop)')[0].count('Bool')
    assert n in (4,5)
    for b in [0,1]:
        code=f's{i}b{b}'
        actual='True' if b else 'False'
        args="(fun "+"_ "*n+"=> "+actual+")"+(" (fun _ => False)" if '(S :' in defs[i] else '')
        begin.append(f'abbrev {code} := item{i} '+args)
        queries.append((code,i,b))
def attempt(i,code):
    return f'simp [{code}, item{i}, Bool.forall_bool, Bool.exists_bool]'
def run(lines):
    f=d/'ConstantChecks.lean';f.write_text('\n'.join(lines)+'\n',encoding='utf8')
    p=subprocess.run(['lean',str(f)],encoding='utf8',capture_output=True,timeout=250)
    if p.returncode:raise ValueError(p.stdout[-2200:]+p.stderr[:300])
    return p.stdout
lines=begin[:]
for code,i,b in queries:
    tac=attempt(i,code)
    lines+=[f'example : {code} ∨ ¬ {code} := by','  first',f'  | (trace "{code} 1"; left; {tac}; done)',f'  | (trace "{code} 0"; right; {tac}; done)',f'  | (trace "{code} ?"; exact Classical.em _)']
result=dict(re.findall(r'^(s\d+b[01]) ([01?])\s*$',run(lines),re.M))
assert len(result)==len(queries)
lines=begin[:]
for code,i,b in queries:
    if result[code]=='?':
        if i in (43,65,301,302):
            extra='' if i in (43,65) else ' (fun _ => True)'
            n=4 if i in (43,65) else 5
            lines.extend([f'theorem t{code} : ¬ {code} := by','  intro h',
               '  have bad := h (fun '+'_ '*n+'=> False)'+extra+' false'*n,'  simp at bad'])
            result[code]='0'
        elif i==81:
            lines.extend([f'theorem t{code} : {code} := by','  intro _ _ _ _ _ _ _','  exact ⟨true, rfl, rfl, rfl⟩'])
            result[code]='1'
        else:raise ValueError([c for c in result if result[c]=='?'])
    else:
        neg='¬ ' if result[code]=='0' else ''
        lines.append(f'theorem t{code} : {neg}{code} := by '+attempt(i,code))
run(lines)
bits=lambda i:''.join(result[f's{i}b{b}'] for b in (0,1))
for r in cases:
    r['gold_bits']=bits(r['gold']);r['candidate_bits_extra']=bits(r['item'])
    r['separated']=int(r['gold_bits']!=r['candidate_bits_extra'])
with (d/'constant_tests.csv').open('w',encoding='utf8',newline='') as f:
    w=csv.DictWriter(f,list(cases[0]));w.writeheader();w.writerows(cases)
print('Judgments',len(result),'items separated',sum(r['separated'] for r in cases))
print('Separated',[(r['item'],r['gold_bits'],r['candidate_bits_extra']) for r in cases if r['separated']])
print('Remaining',[r['item'] for r in cases if not r['separated']])
for tag in ['roundtrip','reconstruction']:
    print(tag,sum(r['separated'] for r in cases if tag in r['tasks']))

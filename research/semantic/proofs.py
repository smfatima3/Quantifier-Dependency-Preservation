"""Emit Lean 4 proofs for the semantic deduplication audit."""
from pathlib import Path
import sys,itertools,csv
from export import archived

BASE = Path(__file__).resolve().parent
analysis = Path(sys.argv[1])
defs = archived(analysis/'data/Quantifier_memory_revision.zip')
header = ['import Std','set_option autoImplicit false','set_option linter.unusedVariables false',
          'set_option maxRecDepth 4000','set_option maxHeartbeats 4000000']
read=lambda n:list(csv.DictReader((BASE/'results'/(n+'.csv')).open(encoding='utf8')))
classes = read('classes')
byclass = {r['representative']:r for r in classes}


def typ(item):
    line = defs[int(item)]
    return line[line.index(' (R'):line.index(' : Prop := ')]


def params(item):
    return ' R S' if '(S :' in typ(item) else ' R'


def decl(item):
    return 'item'+item+params(item)


def merge(a,b,g):
    start='theorem merge'+b + typ(a)+' : '+decl(a)+' ↔ '+decl(b)+' := by'
    from custom import custom
    if custom(a,b):return [start,custom(a,b)]
    basic='item'+a+', item'+b+', Bool.forall_bool, Bool.exists_bool'
    body=['  first','  | rfl','  | (simp ['+basic+', and_assoc, and_left_comm, and_comm, or_assoc, or_left_comm, or_comm]; done)']
    return [start]+body


lines = header+[defs[int(r['item'])] for r in read('assignment')]
for r in classes:
    a = r['representative']
    for b in r['items'].split():
        if b!=a:
            lines.extend(merge(a,b,r['gold']))
(BASE/'Merges.lean').write_text('\n'.join(lines)+'\n',encoding='utf8',newline='\n')

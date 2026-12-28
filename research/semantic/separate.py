"""Generate independent Lean proofs separating semantic class representatives."""
from collections import defaultdict
from pathlib import Path
import itertools,csv,sys,json
from engine import Semantics
from export import archived

BASE = Path(__file__).resolve().parent
analysis = Path(sys.argv[1])
defs = archived(analysis/'data/Quantifier_memory_revision.zip')
read=lambda n:list(csv.DictReader((BASE/'results'/(n+'.csv')).open(encoding='utf8')))
asts=json.loads((BASE/'asts.json').read_text(encoding='utf8'))
assignment={r['item']:r for r in read('assignment')}
classes=read('classes')
groups=defaultdict(list)
for r in classes:
    groups[r['gold']].append(r['representative'])


def fun(bits):
    names=['x'+str(i) for i in range(len(bits).bit_length()-1)]
    def visit(letters,bs):
        if len(set(bs))==1:
            return 'True' if bs[0]=='1' else 'False'
        l,r=bs[:len(bs)//2],bs[len(bs)//2:]
        if l==r:
            return visit(letters[1:],l)
        return '(if '+letters[0]+' then '+visit(letters[1:],r)+' else '+visit(letters[1:],l)+')'
    return '(fun '+' '.join(names)+' => '+visit(names,bits)+')'


header=['import Std','set_option autoImplicit false','set_option linter.unusedVariables false',
        'set_option maxRecDepth 4000','set_option maxHeartbeats 350000']
lines=header+[defs[int(r['representative'])] for r in classes]
record=[]
witnesses=read('separators')
for gold,reps in groups.items():
    formula=assignment[gold]['candidate']
    m=len(assignment[gold]['target'])
    has_s='S ' in formula
    neg='¬' in formula
    first=not neg and not has_s
    sem=Semantics(m, first, has_s)
    roots={i:sem.root(asts[i]) for i in reps}
    masks={}
    for r in witnesses:
        if r['gold']==gold:
            a,b=r['R'],r['S']
            bits=[0]*sem.n
            for j,t in zip(sem.r,a):bits[j]=int(t)
            for j,t in zip(sem.s,b):bits[j]=int(t)
            masks[a,b]=(fun(a)+(' '+fun(b) if has_s else ''),bits)
    for b in ('0','1'):
        a=b*len(sem.r)
        s='0'*len(sem.s)
        masks[a,s]=(fun(a)+(' '+fun(s) if has_s else ''),list(map(int,s+a)))
    for j in range(m):
        bits=sem.bits(lambda *row: ((row[0]==row[j+1] if first else row[-1]==row[j]) != neg),lambda _:True)
        a,b=''.join(str(bits[i]) for i in sem.r),''.join(str(bits[i]) for i in sem.s)
        args=['x'+str(i) for i in range(m)]
        f='(fun '+' '.join(['w']+args if first else args+['w'])+' => w'+(' ≠ ' if neg else ' = ')+args[j]+')'+(' (fun _ => True)' if has_s else '')
        masks[a,b]=(f,bits)
    values={k:{i:sem.bdd.eval(roots[i],bits) for i in reps} for k,(_,bits) in masks.items()}
    def divide(items, path):
        if len(items)<=1:
            return
        def score(k):
            a=sum(values[k][i] for i in items)
            balance=min(a,len(items)-a)
            return len(masks[k][0]) + 14*(len(items)-2*balance) if balance else float('inf')
        best=min(masks,key=score)
        assert score(best)<float('inf')
        l,r=[],[]
        for i in items:
            flag=values[best][i]
            (r if flag else l).append(i)
            name=f'q{gold}_{path}_{i}'
            line='theorem '+name+' : '+('' if flag else '¬ ')+'item'+i+' '+masks[best][0]+' := by'
            proof=['  simp [item'+i+', Bool.forall_bool, Bool.exists_bool]']
            if i in ('43','80','176','301'):
                assert flag==0
                n=m+1
                proof=['  intro h','  have bad := h (fun '+'_ '*n+'=> False)'+(' (fun _ => True)' if has_s else '')+' false'*m+(' false' if not has_s else ''),'  simp at bad']
            elif i=='81':
                assert flag==1
                proof=['  intro _ _ _ _ _ _ _','  exact ⟨true, rfl, rfl, rfl⟩']
            lines.extend([line]+proof)
            record.append(dict(gold=gold,path=path,representative=i,theorem=name,R=best[0],S=best[1],value=flag))
        divide(l,path+'0')
        divide(r,path+'1')
    divide(reps,'b')
    for i,j in itertools.combinations(reps,2):
        assert any(a['representative']==i and b['representative']==j and a['path']==b['path'] and a['value']!=b['value']
                   for a in record for b in record)
    sem.close()
(BASE/'Separate.lean').write_text('\n'.join(lines)+'\n',encoding='utf8',newline='\n')
with (BASE/'results/paths.csv').open('w',encoding='utf8',newline='') as f:
    w=csv.DictWriter(f,list(record[0]))
    w.writeheader()
    w.writerows(record)
print('Generated',len(record),'Lean judgments.')

"""Fixed five-input validation bank. Pure Python, no inference."""
from pathlib import Path
from itertools import product
import json,hashlib
ROOT=Path(__file__).resolve().parent
MODELS=('qwen','deepseek','rho','internlm')
FORMS=('positive','negative','conjunction','implication')
CONSTANTS=('01','10','00','11')
SYSTEM="You translate mathematical statements. Preserve the mathematical content exactly."
EN="Translate the current Lean proposition into precise English in at most four sentences. Preserve scope, arguments, conditions and negations. Return English alone."
BACK="Translate the current English into a Lean 4 proposition of type Prop. Return only the expression, using the public parameters. Use explicitly typed binders and elementary logical notation."
CAP={'english':160,'lean':256}
def prompt(s,phase,value):
    instruction=EN if phase=='english' else BACK
    return "Public Lean parameters: "+s["signature"]+".\n"+instruction+"\n\nCurrent input:\n"+value
def canonical(x):
    return json.dumps(x,ensure_ascii=False,sort_keys=True,separators=(',',':')).encode()
def sha(x):return hashlib.sha256(x).hexdigest()
def sources():
    rows=[]
    sig="(R : "+" → ".join(["Bool"]*6+["Prop"])+")"
    for i in range(4):
        for mask in range(32):
            bits=f'{mask:05b}'
            # Lexical and binder variation. The input argument slots retain a fixed meaning.
            idx=i*32+mask
            sid=f'v{idx:03d}'
            seed='qdp-5-v1-'+sid
            order=lambda tag,vs:sorted(vs,key=lambda j:sha((seed+tag+str(j)).encode()))
            names=order('name','abcdefghjklmnpqrtuvwxyz')[:6]
            w=names.pop()
            slots=order('order',range(5))
            pre=[names[j] for j in slots if bits[j]=='1']
            post=[names[j] for j in slots if bits[j]=='0']
            args=([w]+names if i==0 else names+[w])
            r="R "+" ".join(args)
            core=[r,"¬ ("+r+")","("+r+") ∧ S "+w,"S "+w+" → ("+r+")"][i]
            gold=''.join('∀ '+n+' : Bool, ' for n in pre)+'∃ '+w+' : Bool, '+''.join('∀ '+n+' : Bool, ' for n in post)+core
            rows.append(dict(id=sid,form=FORMS[i],first=i==0,has_s=i>=2,m=5,
                signature=sig+(" (S : Bool → Prop)" if i>=2 else ""),gold=gold,
                names=names,w=w,bits=bits,constants=CONSTANTS[i],visible=bits.count('1')))
    assert len({r['gold'] for r in rows})==len({r['bits']+r['constants'] for r in rows})==128
    return sorted(rows,key=lambda r:sha(('order:v1:'+r['id']).encode()))
def probes(s, common=False):
    # Historical negative sources used disequality. Also compute the uniform family.
    for j in range(5):
        ss=''
        for a in product((0,1),repeat=6):
            y,x=(a[0],a[1:]) if s["first"] else (a[-1],a[:-1])
            eq=x[j]==y
            ss+='1' if eq ^ (s['form']=='negative' and not common) else '0'
        yield ss,('11' if s['has_s'] else None)
    for b in ('0','1'):yield b*64,('00' if s['has_s'] else None)
def load():
    obj=json.loads((ROOT/'bank.json').read_bytes())
    assert obj==sources()
    return obj
if __name__=='__main__':
    rows=sources()
    (ROOT/'bank.json').write_bytes(canonical(rows)+b'\n')
    print('128 sources',sha((ROOT/'bank.json').read_bytes()))

"""CPU-only checks of all sources. No model weights or model responses."""
import sys,subprocess
from design import *
from export import export
from engine import evaluate, Semantics
def exact(s,gold,candidate):
    # An expansion across the witness can be exponentially sensitive to order.
    # Move each possible changed slot next to the witness before abstaining.
    seen=set()
    for pivot in (None,0,1,2,3,4):
        vis=[i for i,b in enumerate(s['bits']) if b=='1' and i!=pivot]
        hid=[i for i,b in enumerate(s['bits']) if b=='0' and i!=pivot]
        if pivot is not None:
            if s['bits'][pivot]=='1':vis.append(pivot)
            else:hid.insert(0,pivot)
        key=tuple(vis+[-1]+hid)
        if key in seen:continue
        seen.add(key)
        try:return ordered(s,gold,candidate,vis,hid)
        except RuntimeError as err:
            if not str(err).startswith('BDD '):raise
    raise RuntimeError('BDD resource limit in every fixed order')
def ordered(s,gold,candidate,vis,hid):
    # Group truth-table variables by the reference's visible inputs, then
    # witness, then hidden inputs. This permutation never changes the atoms.
    a=Semantics(5,s['first'],s['has_s'])
    try:
        y=0 if s['first'] else 5
        xs=[j for j in range(6) if j!=y]
        order=[xs[i] for i in vis]+[y]+[xs[i] for i in hid]
        a.r=[len(a.s)+int(''.join(row[j] for j in order),2) for row in map(lambda x:format(x,'06b'),range(64))]
        assert sorted(a.r)==list(range(len(a.s),len(a.s)+64))
        a.environment[0]=(6,tuple(a.bdd.var(k) for k in a.r))
        return a.difference(a.root(gold),a.root(candidate))
    finally:
        a.close()
def decl(i,s,x): return f"def item{i} {s['signature']} : Prop := ({x})"
def word(s,ast,common=False):
    return ''.join(str(evaluate(ast,5,s["has_s"],r,b)) for r,b in probes(s,common))
def lean_version():
    version=subprocess.check_output(['lean','--version'],encoding='utf8')
    if 'version 4.19.0,' not in version: raise RuntimeError('Lean 4.19.0 required: '+version)
    return version.strip()
def verify():
    rows=load()
    print(lean_version(),flush=True)
    terms=export({i:decl(i,s,s['gold']) for i,s in enumerate(rows)},timeout=300)
    signatures=set()
    for i,s in enumerate(rows):
        gold=terms[i]
        assert exact(s,gold,gold)['equivalent']
        expected=s['bits']+s['constants']
        assert word(s,gold)==word(s,gold,True)==expected
        signatures.add(expected)
    assert len(signatures)==128
    print('All 128 sources elaborated. All 896 expected binary answers matched in each convention.',flush=True)
    return {s['id']:terms[i] for i,s in enumerate(rows)}
if __name__=='__main__': verify()

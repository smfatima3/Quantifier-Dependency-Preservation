"""Deterministic CPU tests with constructed logical controls, never model observations."""
from assess import *
def main():
    rows=load()
    gold=verify()
    pairs={}
    for i,s in enumerate(rows):
        idx=FORMS.index(s['form'])
        t=s['gold']
        prefix,clause=t.rsplit(', ',1)
        rel='R '+' '.join([s['w']]+s['names'] if s['first'] else s['names']+[s['w']])
        if idx==0:changed='¬ ('+rel+')'
        elif idx==1:changed=rel
        elif idx==2:changed='S '+s['w']+' → ('+rel+')'
        else:changed='('+rel+') ∧ S '+s['w']
        pairs[i]=(s,prefix+', '+changed)
        # Move the first coordinate across the witness without changing the matrix.
        x=s['names'][0]
        before=[v for v,b in zip(s['names'],s['bits']) if b=='1' and v!=x]
        after=[v for v,b in zip(s['names'],s['bits']) if b=='0' and v!=x]
        (before if s['bits'][0]=='0' else after).append(x)
        shape=lambda vs:''.join('∀ '+v+' : Bool, ' for v in vs)
        pairs[i+128]=(s,shape(before)+'∃ '+s['w']+' : Bool, '+shape(after)+clause)
    asts=elaborate(pairs)
    snippets=[]
    for i,(s,t) in pairs.items():
        assert safe(t,s)
        res=assess(s,asts[i],gold[s['id']])
        assert res['label']=='different' and res['miss5']==int(i<128) and not res['miss7'],(s['id'],res)
        if i%128<3:snippets.append((i,proof(s,t,res)))
    s=rows[0]
    assert elaborate({0:(s,'R true')})[0]=='invalid'
    assert not safe('by sorry',s) and not safe('True)\\n#eval 1',s)
    assert extract('prose\n'+FENCE+'lean\nTrue\n'+FENCE)==('block','True')
    assert extract('')[0]=='empty'
    assert extract(FENCE+'lean\nTrue\n'+FENCE)==('strict','True')
    fragments=[]
    for i,s in enumerate(rows[:4]):
        ans=assess(s,gold[s['id']],gold[s['id']])
        assert ans['label']=='equivalent'
        fragments.append((1000+i,proof(s,s['gold'],ans)))
    with tempfile.TemporaryDirectory() as d:
        assert certify(fragments+snippets,Path(d))=={i for i,_ in fragments+snippets}
    print('Passed 128 matrix changes and 128 permission flips. Ten independent Lean proof checks passed.')
if __name__=='__main__':main()

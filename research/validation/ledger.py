from design import *
import os
def protocol_hash():
    lock=ROOT/'lock.json'
    if not lock.is_file():raise RuntimeError('Missing protocol lock')
    for n,h in json.loads(lock.read_bytes()).items():
        if sha((ROOT/n).read_bytes())!=h:raise RuntimeError('Protocol change: '+n)
    return sha(lock.read_bytes())
def save(p,payload):
    p.parent.mkdir(parents=True,exist_ok=True)
    raw=canonical({'sha256':sha(canonical(payload)),'data':payload})
    temp=p.with_suffix('.part')
    with temp.open('wb') as f:
        f.write(raw);f.flush()
        try:os.fsync(f.fileno())
        except OSError:pass
    temp.replace(p)
    assert p.read_bytes()==raw
def read_call(p,req):
    row=json.loads(p.read_bytes()); x=row['data']
    assert row['sha256']==sha(canonical(x)) and x['request']==req,p
    assert isinstance(x['ids'],list) and len(x['ids'])<=req['cap'] and type(x['answer']) is str
    if x['reason']=='empty_english':
        assert req['phase']=='lean' and not req['body'] and not x['ids'] and not x['answer']
    else:
        assert req['body'] and req['body'] in x['prompt'] and x['ids'] and x['input_tokens']>0
        assert x['runtime']['model_id']==json.loads((ROOT/'pins.json').read_bytes())['models'][req['model']]
        assert x['runtime']['prompt_hash']==json.loads((ROOT/'token_hashes.json').read_bytes())[req['model']]
        assert x['runtime']['transformers']==('4.48.3' if req['model']=='internlm' else '4.52.4')
        assert x['runtime']['tokenizers']=='0.21.4'
        assert all(type(i) is int and i>=0 for i in x['ids'])
    return x
def paths(run,m,sid,ph):return run/'calls'/m/(sid+'-'+ph+'.json')
def expected_request(run,s,m,ph,pin):
    parent=None;value=s['gold']
    if ph=='lean':
        path=paths(run,m,s['id'],'english')
        v=read_call(path,expected_request(run,s,m,'english',pin))
        value=v['answer'];parent=sha(canonical(v))
    return dict(protocol=pin,model=m,sid=s['id'],phase=ph,cap=CAP[ph],parent=parent,body=prompt(s,ph,value) if value else '')
def complete(run):
    pin=protocol_hash()
    rows=[]
    for m in MODELS:
        for s in load():
            pair=[read_call(paths(run,m,s['id'],p),expected_request(run,s,m,p,pin)) for p in CAP]
            rows.append((m,s,*pair))
    assert len(rows)==512 and len(list((run/'calls').glob('*/*.json')))==1024
    return rows
def evidence(pairs):
    return sha(canonical([sha(canonical(v)) for _,_,a,b in pairs for v in (a,b)]))

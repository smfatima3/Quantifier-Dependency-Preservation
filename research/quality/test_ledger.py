"""Offline transport fixtures in a disposable directory. No model calls."""
import sys,tempfile
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/'validation'))
from colab import Study
from package_run import *
from assess import grade
with tempfile.TemporaryDirectory() as td:
    local=Path(td)
    x=Study(local,local,'Preview')
    x.prepare()
    assert 'design-only' in x.archive().name
    run=x.run
    for m in MODELS:
        fake=dict(model_id=json.loads((ROOT/'pins.json').read_bytes())['models'][m],
                  transformers='4.48.3' if m=='internlm' else '4.52.4',tokenizers='0.21.4',
                  prompt_hash=json.loads((ROOT/'token_hashes.json').read_bytes())[m])
        for i,s in enumerate(load()):
            for ph in CAP:
                req=expected_request(run,s,m,ph,x.pin)
                body=req['body']
                ans=('fixture' if i<10 else '') if ph=='english' else (s['gold'] if i<2 and m=='qwen' else '')
                datum=dict(request=req,reason='eos' if body else 'empty_english',ids=[2] if body else [],prompt=body,input_tokens=int(bool(body)),answer=ans,runtime=fake)
                save(paths(run,m,s['id'],ph),datum)
        if m=='qwen':assert 'partial' in x.archive().name
    assert 'partial' in x.archive().name
    grade(run)
    a=inspect_run(run)
    assert a['certificates']==2 and a['actual_requests']==552
    grade(run)
    assert inspect_run(run)==a
    assert '-complete' in x.archive().name
    # A corrupted response must invalidate the final verdict.
    bad=paths(run,'qwen',load()[0]['id'],'english')
    bad.write_bytes(b'{}')
    assert '-partial' in x.archive().name
    print('PASS design, missing model, ungraded, 1024 record fixture, 512 rows, resume, export, tamper detection')

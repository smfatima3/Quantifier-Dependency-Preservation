"""Local state only. Submission and execution use a separate Hugging Face client."""
import hashlib,os,json,shutil,time,zipfile,sys,subprocess
from pathlib import Path
BASE=Path(__file__).resolve().parent
STORE=Path(os.environ.get('QM_STATE',BASE.parent/'state')).resolve()
STORE.mkdir(parents=True,exist_ok=True)
RUN=STORE/'run'
RUN.mkdir(exist_ok=True)
SPEC=json.loads((BASE.parent/'space/frozen.json').read_bytes())
ID=SPEC['kit']
def progress(**kw):
    print(time.strftime('%H:%M:%SZ',time.gmtime()),json.dumps(kw,ensure_ascii=False),flush=True)
def digest_file(p):
    with open(p,'rb') as fh:
        return hashlib.file_digest(fh,'sha256').hexdigest()
def publish(*args):raise RuntimeError('Publishing is disabled')
def snapshot(phase):
    if phase!='verified':return
    target=STORE/'fixed_generation.zip'
    with zipfile.ZipFile(target.with_suffix('.tmp'),'w',compression=zipfile.ZIP_DEFLATED) as z:
        for p in sorted(RUN.rglob('*')):
            if p.is_file() and p.suffix in ('.sqlite','.json'):z.write(p,p.relative_to(STORE).as_posix())
        for name in ['cpu.json','zero-reservations.json']:
            if (STORE/name).exists():z.write(STORE/name,'audit/'+name)
    target.with_suffix('.tmp').replace(target)
    print('Local generation archive',target,digest_file(target),flush=True)
_pipe=None
def remote(tok,mode,prompts,cap):
    global _pipe
    data=dict(mode=mode,kit=ID,prompts=prompts,cap=cap)
    env=os.environ.copy()
    env.pop('PYTHONPATH',None)
    if env.get('QM_CLIENT_LIB'):env['PYTHONPATH']=env['QM_CLIENT_LIB']
    cmd=[env.get('QM_CLIENT_PY',sys.executable),'-B',str(BASE.parent/'transport.py'),str(STORE/'state.json')]
    if _pipe is None:
        _pipe=subprocess.Popen(cmd+['--batch'],env=env,stdin=subprocess.PIPE,stdout=subprocess.PIPE)
    _pipe.stdin.write(json.dumps(data).encode()+b'\n')
    _pipe.stdin.flush()
    result=_pipe.stdout.readline()
    if not result:raise RuntimeError('Transport closed. Review the preceding message. Completed calls are saved.')
    r=json.loads(result)
    m=r['meta']
    assert (m['mode'],m['device'])==(mode,'cpu' if mode=='cpu' else 'cuda')
    assert (m['model'],m['revision'])==(SPEC['repo'],SPEC['revision'])
    assert m['dtype']=='BF16' and m['weights_sha_verified'] is True and m['transformers']=='4.52.4' and m['tokenizers']=='0.21.4'
    assert r['kit']==ID and r['lengths']==[len(tok.encode(p,add_special_tokens=False)) for p in prompts]
    assert len(r['tokens'])==len(prompts)
    print('Verified',mode,len(prompts),'prompts,',m['elapsed_s'],'s of server processing',flush=True)
    return r['tokens'],r['lengths'],m

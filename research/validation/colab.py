"""Colab orchestration. All long tasks run as logged child processes."""
import sys,os,threading,time,platform,shutil,subprocess,tempfile,uuid
from ledger import *
from package_run import inspect_run,package
TF={'4.52.4':['qwen','deepseek','rho'],'4.48.3':['internlm']}
PINS=json.loads((ROOT/'pins.json').read_bytes())
REQ=['huggingface-hub==0.33.0','tokenizers==0.21.4','safetensors==0.5.3','accelerate==1.7.0',
     'sentencepiece==0.2.1','einops==0.8.1']
class Study:
    def __init__(self,local,store,action):
        self.pin=protocol_hash()
        self.local=Path(local)
        self.action=action
        self.cache=self.local/'model-files'
        self.run=Path(store)/('validation-128-'+self.pin[:12])
        self.logs=self.run/'logs'
        self.logs.mkdir(exist_ok=True,parents=True)
        self.lib={}
        self.ok=False
        self.env=dict(os.environ,PYTHONDONTWRITEBYTECODE='1',PYTHONUTF8='1',PYTHONUNBUFFERED='1',
            HF_HOME=str(self.local/'hf'),HF_HUB_DOWNLOAD_TIMEOUT='120',HF_HUB_ETAG_TIMEOUT='45',
            HF_HUB_DISABLE_PROGRESS_BARS='1',HF_HUB_DISABLE_TELEMETRY='1',PYTHONPATH='',VALIDATION_GENERATE='NO')
        for key in ('PYTHONOPTIMIZE','HF_TOKEN','HUGGING_FACE_HUB_TOKEN','TRANSFORMERS_CACHE','VALIDATION_BATCH'):
            self.env.pop(key,None)
        self.cpu=dict(CUDA_VISIBLE_DEVICES='')
        self.blocked=False
        print('Mode',action,'|',len(load()),'sources |',len(MODELS),'models | protocol',self.pin)
        print('Run directory',self.run)
        print('Records',self.count(),'/1024')
    def count(self):
        return len(list((self.run/'calls').glob('*/*.json')))
    def call(self,label,argv,**changes):
        clock=time.monotonic()
        logfile=self.logs/(label+'.log')
        print('Starting',label,flush=True)
        # Use a local log while a child is alive. Copy it to Drive even on failure.
        live=self.local/(label+'-'+uuid.uuid4().hex[:8]+'.log')
        with live.open('w',encoding='utf8') as f:
            p=subprocess.Popen(list(map(str,argv)),env={**self.env,**changes},cwd=ROOT,stdout=f,stderr=subprocess.STDOUT)
        def show():
            nonlocal cursor
            with live.open('rb') as f:
                f.seek(cursor);raw=f.read();cursor=f.tell()
            if raw:print(raw.decode('utf8','replace')[-1500:].rstrip(),flush=True)
        cursor=0
        try:
            while p.poll() is None:
                try:p.wait(timeout=30)
                except subprocess.TimeoutExpired:
                    show()
                    print(label,round(time.monotonic()-clock),'seconds elapsed |',self.count(),'/1024 records',flush=True)
            show()
        finally:
            if p.poll() is None:
                p.terminate()
                try:p.wait(timeout=8)
                except subprocess.TimeoutExpired:p.kill();p.wait()
            shutil.copyfile(live,logfile)
        if p.returncode:raise RuntimeError(f'{label} exited {p.returncode}. See {logfile}')
    def lean(self):
        found=shutil.which('lean')
        if found:
            p=subprocess.run([found,'--version'],capture_output=True,text=True)
            if 'version 4.19.0,' in p.stdout:return
        if platform.system()!='Linux' or platform.machine() not in ('x86_64','amd64'):raise RuntimeError('Install Lean 4.19.0 or use standard Colab Linux.')
        folder='lean-4.19.0-linux'
        binary=self.local/folder/'bin'/'lean'
        if not (binary.parent.parent/'.ready').exists():
            if not shutil.which('zstd'):
                self.call('zstd-index',['apt-get','-qq','update'])
                self.call('zstd-tools',['apt-get','install','-qq','-y','zstd'])
            arch=self.local/(folder+'.tar.zst')
            url='https://github.com/leanprover/lean4/releases/download/v4.19.0/'+arch.name
            self.call('lean-download',['curl','-fsSL','--retry','4','--retry-all-errors','--connect-timeout','35','-o',arch,url])
            if arch.stat().st_size<300_000_000:raise RuntimeError('Incomplete or unexpected Lean release archive')
            self.call('lean-extract',['tar','--zstd','-xf',arch,'-C',self.local])
            self.call('lean-version',[binary,'--version'])
            (binary.parent.parent/'.ready').touch()
            arch.unlink()
        self.env['PATH']=str(binary.parent)+os.pathsep+self.env['PATH']
    def libraries(self):
        if not (3,11)<=sys.version_info[:2]<=(3,13):raise RuntimeError('Select Colab with Python 3.11–3.13.')
        for ver,keys in TF.items():
            path=self.local/('packages-'+ver)
            if not (path/'.ready').exists():
                self.call('libraries-'+ver,[sys.executable,'-m','pip','install','--no-cache-dir','-q','--disable-pip-version-check',
                    '--no-deps','--only-binary=:all:','--upgrade','--target',path,'transformers=='+ver,*REQ])
                (path/'.ready').touch()
            for k in keys:self.lib[k]=str(path)
        for k in MODELS:
            self.call('check-'+k,[sys.executable,'-u',ROOT/'runner.py','check',k,self.cache,self.run],
                      PYTHONPATH=self.lib[k],**self.cpu)
    def prepare(self):
        self.ok=False
        if self.action=='Preview':
            print('No Drive mount, model download, or generation. The full protocol is in the design archive.')
            return
        if self.action=='Export only':return
        if self.action=='Run all four' and self.count()<1024:
            gpu="import torch as t; assert t.cuda.is_available() and t.cuda.is_bf16_supported() and t.cuda.mem_get_info()[0]>=(16<<30), 'Use L4, A100 or another supported BF16 GPU with at least 16 GiB free'; print(t.__version__, t.cuda.get_device_name())"
            self.call('hardware',[sys.executable,'-c',gpu])
        self.lean()
        if self.action=='Check CPU':
            self.call('logical-controls',[sys.executable,'-u',ROOT/'selftest.py'],**self.cpu)
        elif self.action=='Run all four' and self.count()<1024:
            self.call('bank',[sys.executable,'-u',ROOT/'preflight.py'],**self.cpu)
        if self.action=='Check CPU' or self.action=='Run all four' and self.count()<1024:self.libraries()
        self.ok=True
    def model(self,key):
        assert key in MODELS
        if self.action!='Run all four':return
        if not self.ok or self.blocked:raise RuntimeError('Resolve the earlier error and rerun preparation.')
        self.blocked=True
        if all(paths(self.run,key,s['id'],ph).is_file() for s in load() for ph in CAP):
            print(key,'records already present. Checking saved data.')
        else:
            self.call('generate-'+key,[sys.executable,'-u',ROOT/'runner.py','run',key,self.cache,self.run],
                PYTHONPATH=self.lib[key],VALIDATION_GENERATE='YES',VALIDATION_BATCH='4')
        for s in load():
            for ph in CAP:read_call(paths(self.run,key,s['id'],ph),expected_request(self.run,s,key,ph,self.pin))
        print(key,'validated 256 phase records.')
        # Only the notebook's own downloaded weight shards are temporary.
        for name in PINS['weights'][key]:
            f=self.cache/key/name
            if f.is_file() and f.resolve().parent==(self.cache/key).resolve():f.unlink()
        self.blocked=False
    def grade(self):
        if self.action not in ('Run all four','Grade saved run'):return
        if not self.ok or self.blocked:raise RuntimeError('Preparation or generation failed. The last cell can export partial records.')
        if self.count()!=1024:
            print('Saved',self.count(),'phase records. Full grading awaits all 1,024. You can export now.')
            return
        try:inspect_run(self.run)
        except Exception:self.call('grade',[sys.executable,'-u',ROOT/'assess.py',self.run],**self.cpu)
        info=inspect_run(self.run)
        print('Ledger verified.',info['actual_requests'],'actual requests and',info['certificates'],'Lean certificates.')
        from IPython.display import display
        import pandas as pd
        display(pd.DataFrame(info['primary'])[['model','scheduled','typed','equivalent','different','no_verdict','miss5','additional','miss7','delta_detection_pp']])
    def archive(self):
        return package(self.run,self.run.parent)

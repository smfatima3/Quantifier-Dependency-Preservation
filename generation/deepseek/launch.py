"""Run each stage in a fresh process so model memory is released before grading."""
from pathlib import Path
import os,sys,subprocess,time,zipfile,json,shutil,sqlite3,platform,traceback
from contextlib import closing
import study,judge,storage,checks
from storage import BASE,RUN,STORE,ID,progress,snapshot,publish,digest_file
assert __debug__
PACKAGES=['transformers==4.52.4','huggingface-hub==0.33.0','accelerate==1.7.0','tokenizers==0.21.4',
          'safetensors==0.5.3','sentencepiece==0.2.1','einops==0.8.1']
def install():
    lib=BASE/'lib'
    marker=lib/'packages.json'
    version=[sys.version.split()[0]]+PACKAGES
    if not marker.exists() or checks.load(marker)!=version:
        progress(phase='Installing isolated text dependencies')
        # Colab provides CUDA PyTorch and its own system libraries. Never modify them.
        cmd=[sys.executable,'-m','pip','install','--disable-pip-version-check','--no-input','--target',str(lib),
             '--quiet','--upgrade','--only-binary=:all:','--no-deps','--retries','4','--timeout','90']
        clean=os.environ.copy()
        clean.pop('PYTHONPATH',None)
        subprocess.run(cmd+PACKAGES,env=clean,check=True)
        import importlib.util as util
        missing=[pkg for module,pkg in [('filelock','filelock'),('yaml','pyyaml'),('regex','regex'),('requests','requests'),
            ('jinja2','jinja2'),('psutil','psutil'),('tqdm','tqdm'),('fsspec','fsspec'),('packaging','packaging')] if util.find_spec(module) is None]
        if missing:subprocess.run(cmd+missing,env=clean,check=True)
        study.save(marker,version)
    check="""import torch,transformers,tokenizers,accelerate,huggingface_hub,einops,sentencepiece,safetensors
assert transformers.__version__=='4.52.4' and tokenizers.__version__=='0.21.4'
from packaging.version import Version
assert Version(torch.__version__.split('+')[0])>=Version('2.6.0'),'Choose a current Colab runtime with PyTorch >= 2.6 for DeepSeek .bin loading.'
assert torch.cuda.is_available() and torch.cuda.is_bf16_supported(),'Choose an L4 GPU in Colab.'
print('PyTorch',torch.__version__,'Transformers',transformers.__version__,'GPU',torch.cuda.get_device_name(0),flush=True)
"""
    subprocess.run([sys.executable,'-c',check],check=True)
    import importlib
    importlib.invalidate_caches()
    sys.path.insert(0,str(lib))

def lean():
    exe=BASE/'lean-4.19.0-linux/bin/lean'
    if not exe.is_file():
        progress(phase='Installing Lean 4.19.0')
        pkg='lean-4.19.0-linux.tar.zst'
        archive=BASE/pkg
        if not archive.exists() or archive.stat().st_size!=343842845:
            subprocess.run(['curl','-fsSL','--retry','4','--retry-all-errors','--connect-timeout','25','-o',str(archive),
                            'https://github.com/leanprover/lean4/releases/download/v4.19.0/'+pkg],check=True)
        if archive.stat().st_size!=343842845:raise IOError('Incomplete Lean archive. Rerun to resume.')
        if shutil.which('zstd'):
            subprocess.run(['tar','--zstd','-xf',str(archive),'-C',str(BASE)],check=True)
        else:
            dest=BASE/'unpack'
            subprocess.run([sys.executable,'-m','pip','install','--no-deps','--quiet','--target',str(dest),'--upgrade','zstandard==0.25.0'],check=True)
            sys.path.insert(0,str(dest))
            import zstandard,tarfile
            with archive.open('rb') as raw,zstandard.ZstdDecompressor().stream_reader(raw) as stream,tarfile.open(fileobj=stream,mode='r|') as tar:
                tar.extractall(BASE,filter='data')
        if exe.is_file():archive.unlink()
    version=subprocess.check_output(['lean','--version'],text=True)
    assert 'version 4.19.0' in version and '6caaee842e94' in version,version
    if not (RUN/'calibration.json').exists():
        progress(phase='Replaying the 105 CPU calibration files')
        tests=[p.read_text(encoding='utf8').removeprefix(judge.PRE) for p in sorted(Path('assets/calibration').glob('*.lean'))]
        assert len(tests)==105
        for i in range(0,len(tests),20):
            assert set(judge.batch(tests[i:i+20]))=={'ok'},'Lean calibration failed'
        study.save(RUN/'calibration.json',dict(lean=version.strip(),passed=len(tests),design=ID))
        print('105 calibration certificates verified on CPU.',flush=True)

def export():
    complete=(RUN/'analysis/checked.json').exists()
    if complete:
        marker=checks.load(RUN/'analysis/checked.json')
        assert marker['design']==ID and marker['groups']==228
        for label in study.MODELS:checks.verify(label)
        assert len(checks.rows(RUN/'analysis/checkpoints.csv'))==5872
    generated=all((RUN/(m+'-done.json')).exists() for m in study.NEW)
    for m in study.NEW:
        if (RUN/(m+'-done.json')).exists():checks.verify(m)
    stage='complete' if complete else 'generated' if generated else 'partial'
    filename='math4-L4-'+ID[:12]+'-'+stage+'.zip'
    dest=STORE/filename
    tmp=BASE/('building-'+filename)
    files={}
    for directory in ['assets','reference','code','run']:
        for p in sorted(Path(directory).rglob('*')):
            if p.is_file() and '__pycache__' not in p.parts and p.suffix not in ('.pyc','.tmp','.partial','.lock'):
                files[p.as_posix()]=p
    files['README.md']=Path('README.md')
    manifest={n:digest_file(p) for n,p in files.items()}
    meta=dict(status=stage,design=ID,scope='moderate',models=study.MODELS,generated_models=study.NEW,original=checks.load(Path('reference/provenance.json')),
              expected_per_model={'trajectories':494,'checkpoints':1468},packages=PACKAGES,created_utc=time.strftime('%Y-%m-%dT%H:%M:%SZ',time.gmtime()))
    with zipfile.ZipFile(tmp,'w',zipfile.ZIP_DEFLATED,compresslevel=5) as z:
        z.writestr('export.json',json.dumps(meta,indent=2))
        z.writestr('files.sha256.json',json.dumps(manifest,indent=1))
        for n,p in files.items():z.write(p,n)
    with zipfile.ZipFile(tmp) as z:
        assert z.testzip() is None
        for name,digest in manifest.items():assert study.digest(z.read(name))==digest,name
        if complete:assert {'run/analysis/group_summary.csv','run/analysis/paired.csv','run/analysis/comparison.csv','run/analysis/complete.json','run/analysis/replication.csv','run/analysis/directions.csv','run/analysis/source_agreement.csv','run/analysis/format_sensitivity.csv'}<=set(z.namelist())
    publish(tmp,dest)
    final=BASE/filename
    tmp.replace(final)
    study.save(BASE/'exported.json',dict(local=str(final),drive=str(dest),stage=stage,sha256=digest_file(final)))
    print('Verified',stage,'archive',dest,flush=True)

def stage(name):
    if name=='prepare':
        storage.restore()
        checks.design()
        for label in study.MODELS:
            if label in study.FROZEN or (RUN/(label+'-done.json')).is_file():checks.verify(label)
        print('Matched design confirmed. Each new model has 494 trajectories and 1,468 checkpoints.',flush=True)
    elif name in study.NEW:
        if (RUN/(name+'-done.json')).exists():
            checks.verify(name)
            print(name,'is complete. No weights or GPU calls needed.',flush=True)
            return
        if os.environ.get('QM_MODE')=='grade_only':
            raise RuntimeError('Generation incomplete for '+name+'. Resume in auto or generate_only on L4.')
        if not shutil.which('nvidia-smi'):raise RuntimeError('Select L4 in Colab for generation.')
        install()
        import worker
        worker.verify_inputs(name,RUN,Path('assets'))
        lean()
        progress(phase='Initializing '+name)
        worker.main(name,RUN,Path('assets'))
        checks.verify(name)
    elif name=='grade':
        if not all((RUN/(m+'-done.json')).exists() for m in study.NEW):raise RuntimeError('Both generations are required.')
        checks.diagnostics()
        if (RUN/'analysis/checked.json').exists():
            print('Already graded. The export is ready.',flush=True)
            return
        lean()
        progress(phase='Preparing the Lean comparison')
        import grade
        checks.finish()
    elif name=='export':export()
    else:raise ValueError(name)

if __name__=='__main__':
    import fcntl
    with open('.job.lock','a+') as lock:
        try:fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB)
        except BlockingIOError:raise RuntimeError('A worker for this run is active. Wait for it before launching another.')
        name=sys.argv[1]
        try:
            progress(phase=name)
            stage(name)
            progress(phase=name+' finished')
        except BaseException:
            traceback.print_exc()
            try:
                if name in (*study.NEW,'grade'):
                    snapshot('interrupted-'+name)
            except Exception:traceback.print_exc()
            sys.exit(1)

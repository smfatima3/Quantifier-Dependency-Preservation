"""Drive is used for sequential file copies only, never for a live SQLite database."""
from pathlib import Path
import os,sys,json,time,sqlite3,hashlib,shutil,zipfile
from contextlib import closing
from study import save,NEW
BASE=Path.cwd()
RUN=BASE/'run'
STORE=Path(os.environ['QM_STORE'])
ID=os.environ['QM_ID']
def digest_file(p):
    h=hashlib.sha256()
    with p.open('rb') as f:
        for b in iter(lambda:f.read(4<<20),b''):h.update(b)
    return h.hexdigest()
def publish(src,dest):
    tmp=dest.with_suffix(dest.suffix+'.tmp')
    shutil.copyfile(src,tmp)
    if digest_file(src)!=digest_file(tmp):raise IOError('Drive copy mismatch for '+str(dest))
    tmp.replace(dest)
def inspect(p):
    with zipfile.ZipFile(p) as z:
        if z.testzip() is not None:raise IOError('Invalid CRC')
        info=json.loads(z.read('_snapshot.json'))
        if info['id']!=ID:raise ValueError('Run mismatch')
        if any(not (BASE/n).resolve().is_relative_to(RUN.resolve()) or not n.startswith(('run/rho','run/deepseek','run/analysis/','run/diagnostics/')) for n in z.namelist() if n!='_snapshot.json'):raise ValueError('Unexpected member')
        if not any('run/'+m+'.sqlite' in z.namelist() for m in NEW):raise IOError('Missing ledger')
        return info
def snapshot(stage):
    if not any((RUN/(m+'.sqlite')).exists() for m in NEW):return
    state=BASE/'serial.json'
    seq=(json.loads(state.read_bytes()) if state.exists() else 0)+1
    temp=BASE/'saving.zip'
    info=dict(id=ID,sequence=seq,stage=stage,created_utc=time.strftime('%Y-%m-%dT%H:%M:%SZ',time.gmtime()))
    with zipfile.ZipFile(temp,'w',zipfile.ZIP_DEFLATED,compresslevel=1) as z:
        z.writestr('_snapshot.json',json.dumps(info))
        for p in sorted(RUN.iterdir()):
            if not (p.name.startswith(NEW) or p.name in ('analysis','diagnostics')):continue
            for f in (p.rglob('*') if p.is_dir() else [p]):
                if f.is_file() and f.suffix in ('.sqlite','.json','.csv','.lean'):
                    z.write(f,f.relative_to(BASE).as_posix())
    assert inspect(temp)==info
    dest=STORE/('resume-'+str(seq%2)+'.zip')
    publish(temp,dest)
    save(state,seq)
    save(BASE/'last_saved.json',info)
def restore():
    backups=[STORE/('resume-'+str(k)+'.zip') for k in range(2)]
    valid=[]
    state=BASE/'serial.json'
    here=json.loads(state.read_bytes()) if state.exists() else 0
    for idx,p in enumerate(backups):
        if not p.is_file():continue
        try:
            local=BASE/('candidate-'+str(idx)+'.zip')
            shutil.copyfile(p,local)
            valid.append((inspect(local)['sequence'],local))
        except Exception as ex:print('Unreadable snapshot',p.name,str(ex),flush=True)
    if not valid and any(p.exists() for p in backups) and not any((RUN/(m+'.sqlite')).is_file() for m in NEW):
        raise RuntimeError('No readable snapshot. Check Drive access before generating more responses.')
    if valid:
        seq,src=max(valid)
        if seq>here or not any((RUN/(m+'.sqlite')).is_file() for m in NEW):
            with zipfile.ZipFile(src) as z:
                for name in z.namelist():
                    if name=='_snapshot.json':continue
                    dst=BASE/name
                    dst.parent.mkdir(parents=True,exist_ok=True)
                    tmp=dst.with_suffix('.recovering')
                    tmp.write_bytes(z.read(name))
                    tmp.replace(dst)
            save(state,seq)
            print('Restored Drive snapshot',seq,flush=True)
    for m in NEW:
        disk=RUN/(m+'.sqlite')
        if disk.exists():
            with closing(sqlite3.connect(disk)) as db:
                assert db.execute('PRAGMA integrity_check').fetchall()==[('ok',)]
                print(m,'saved unique calls',db.execute('select count(*) from calls').fetchone()[0],flush=True)
        elif (RUN/(m+'-done.json')).exists() or list((RUN/(m+'-records')).glob('*.json')):
            raise RuntimeError('Records require their corresponding ledger for '+m)
def progress(**kwargs):
    save(BASE/'progress.json',dict(updated=time.time(),**kwargs))

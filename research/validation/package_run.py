"""Verify the run against its frozen design. Partial archives cannot be called complete."""
import csv,sys,re,zipfile,tempfile,shutil
from ledger import *
def inspect_run(run):
    pairs=complete(run); folder=run/'analysis'
    meta=json.loads((folder/'complete.json').read_bytes())
    assert meta['hash']==protocol_hash() and meta['verified_records']==1024
    assert meta['scheduled']==512 and evidence(pairs)==meta['evidence']
    for k in ('cases','summary'):assert sha((folder/(k+'.csv')).read_bytes())==meta[k]
    read=lambda k:list(csv.DictReader((folder/(k+'.csv')).open(encoding='utf8',newline='')))
    a=read('cases')
    assert len(a)==512 and [(r['model'],r['id']) for r in a]==[(m,s['id']) for m,s,_,_ in pairs]
    certified=[]
    for name,h in meta['proofs'].items():
        assert name==h+'.lean' and re.fullmatch('[0-9a-f]{64}',h)
        src=(folder/'certificates'/name).read_bytes()
        assert sha(src)==h
        certified.extend(int(x) for x in re.findall(rb'(?m)^namespace V([0-9]+)$',src))
    assert sorted(certified)==[int(r['index']) for r in a if r['certificate']=='1']
    assert len(certified)==meta['certified']
    primary=[r for r in read('summary') if r['subset']=='all' and r['reader']=='strict' and r['reference']=='exact']
    assert len(primary)==5 and [r['model'] for r in primary]==[*MODELS,'micro']
    for r in primary:
        assert int(r['scheduled'])==(512 if r['model']=='micro' else 128)
        assert int(r['scheduled'])==sum(int(r[k]) for k in ('equivalent','different','no_verdict'))
        assert int(r['miss5'])==int(r['additional'])+int(r['miss7'])
    return dict(status='complete',protocol=protocol_hash(),records=1024,round_trips_scheduled=512,
        actual_requests=sum(e['reason']!='empty_english' for _,_,a,b in pairs for e in (a,b)),
        certificates=len(certified),proof_files=list(meta['proofs']),primary=primary)
def package(run,target):
    pin=protocol_hash();n=len(list((run/'calls').glob('*/*.json')))
    info=dict(status='partial' if n else 'design-only',records=n,protocol=pin)
    if n:
        try:info=inspect_run(run)
        except Exception as exc:info['issue']=type(exc).__name__+' '+str(exc)[:200]
    files={'protocol/'+n:ROOT/n for n in [*json.loads((ROOT/'lock.json').read_bytes()),'lock.json']}
    for m in MODELS:
        for s in load():
            for phase in CAP:
                f=paths(run,m,s['id'],phase)
                if f.exists():files['run/'+f.relative_to(run).as_posix()]=f
    for sub in ('analysis','logs'):
        for f in (run/sub).rglob('*'):
            if not f.is_file() or f.suffix not in {'.csv','.json','.log','.lean','.txt'}:continue
            if sub=='analysis' and info['status']!='complete' and f.name in {'complete.json','cases.csv','summary.csv'}:continue
            if f.suffix=='.lean' and 'proof_files' in info and f.name not in info['proof_files']:continue
            files['run/'+f.relative_to(run).as_posix()]=f
    target.mkdir(exist_ok=True,parents=True)
    out=target/('QDP128-'+pin[:12]+'-'+info['status']+'.zip')
    with tempfile.TemporaryDirectory() as d:
        temp=Path(d)/out.name
        with zipfile.ZipFile(temp,'w',8) as z:
            checks=[]
            for n,p in sorted(files.items()):
                body=p.read_bytes()
                z.writestr(n,body);checks.append(sha(body)+'  '+n)
            body=canonical(info)
            z.writestr('STATUS.json',body);checks.append(sha(body)+'  STATUS.json')
            z.writestr('SHA256SUMS','\n'.join(checks)+'\n')
        with zipfile.ZipFile(temp) as z:assert z.testzip() is None
        dest=out.with_suffix('.zip.part')
        shutil.copyfile(temp,dest)
        assert sha(dest.read_bytes())==sha(temp.read_bytes())
        dest.replace(out)
    print('Status',info['status'],'| saved records',info['records'],'/1024')
    if 'issue' in info:print('No final result:',info['issue'])
    for r in info.get('primary',[]):
        print(r['model'],' | '.join(k+' '+r[k] for k in ['scheduled','typed','different','miss5','miss7','delta_detection_pp']))
    print('Archive',out)
    return out
if __name__=='__main__':
    if not __debug__:raise RuntimeError('Assertions are required.')
    package(Path(sys.argv[1]),Path(sys.argv[2]))

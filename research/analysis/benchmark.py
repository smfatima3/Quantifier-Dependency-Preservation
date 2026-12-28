"""Matched, single-threaded Lean certificate replay on distinct round-trip outputs."""
import argparse, collections, gc, platform, re, statistics, subprocess, tempfile, time
from pathlib import Path
from audit_common import ROOT, archive, digest, rows, write_csv, write_json

ROUTES = ('whole','coordinate','staged')
def read_proofs(z):
    definitions = {}
    probes = {}
    results = {}
    for name in z.namelist():
        if not re.fullmatch(r'probes/Probes\d+\.lean',name):continue
        src=z.read(name).decode().replace('\r','')
        for i,line in re.findall(r'^(def item(\d+) .+)$',src,re.M):
            assert line not in definitions
            definitions[line]=i
        for line,i,j in re.findall(r'^(abbrev p(\d+)c(\d+) .+)$',src,re.M):
            assert (i,int(j)) not in probes
            probes[i,int(j)]=line
        for m in re.finditer(r'^theorem result_p(\d+)c(\d+) : (¬ )?p\1c\2 := by.*?(?=^(?:theorem|def|abbrev) |\Z)',src,re.M|re.S):
            i,j=m.group(1),int(m.group(2))
            assert (i,j) not in results
            results[i,j]=('0' if m.group(3) else '1',m.group(0).strip())
    assert (len(definitions),len(probes),len(results))==(331,1160,1160)
    supplement = z.read('probes/Supplement.lean').decode().replace('\r','')
    extra = {m.group(1):m.group(0).strip() for m in re.finditer(
        r'^theorem checked(\d+)\b.*?(?=^theorem |\Z)',supplement,re.M|re.S)}
    assert len(extra)==19
    return definitions,probes,results,extra

def make_cases(study):
    with archive(study/'data','evidence') as z:
        definitions,probes,results,extra=read_proofs(z)
        items = rows((study/'model_analysis/results/distinct_items.csv').read_bytes())
        assert digest((study/'model_analysis/results/distinct_items.csv').read_bytes()) == next(
            line.split()[0] for line in (study/'SHA256SUMS').read_text(encoding='utf8').splitlines()
            if line.endswith('  model_analysis/results/distinct_items.csv'))
        cases=[]
        for item in items:
            if 'roundtrip' not in item['tasks'].split():continue
            i,g,pr=item['item'],item['gold'],item['proof']
            assert definitions[i].endswith('('+item['candidate']+')')
            assert definitions[g].endswith('('+item['formula']+')')
            probe_text=[definitions[i]]
            observed=item['candidate_bits']
            target=item['target']
            assert len(observed)==len(target) in (3,4)
            first=None
            for j,(v,w) in enumerate(zip(observed,target)):
                assert results[i,j][0]==v and results[g,j][0]==w
                probe_text.append(probes[i,j]+'\n'+results[i,j][1])
                if first is None and v!=w:first=j+1
            assert bool(first)==(item['coordinate']=='W')
            if first:assert item['whole_extended']=='W'
            if pr.startswith('Supplement.lean:'):
                assert pr=='Supplement.lean:checked'+i
                full='\n'.join([definitions[g],definitions[i],extra[i]])
            else:
                f=z.read('certificates/'+pr+'.lean')
                assert digest(f)==pr
                full=f.decode().replace('\r','').split('\n',1)[1].strip()
            assert not re.search(r'\b(sorry|admit|axiom)\b',full)
            cases.append((i,pr,item['whole_extended'],first,probe_text,full))
    assert len(cases)==214 and len({i for i,*_ in cases})==214
    assert sum(bool(t[3]) for t in cases)==94
    return cases

def source(cases,route):
    blocks=['import Std','set_option autoImplicit false','set_option linter.unusedVariables false']
    for i,_,_,first,probes,full in cases:
        if route in ('coordinate','staged'):
            count=len(probes)-1 if route=='coordinate' or not first else first
            blocks.extend(['namespace Bits'+i,*probes[:count+1],'end Bits'+i])
        if route=='whole' or (route=='staged' and not first):
            blocks.extend(['namespace Entire'+i,full,'end Entire'+i])
    return '\n'.join(blocks)+'\n'

def timed(lean,path):
    start=time.perf_counter_ns()
    p=subprocess.run([lean,'-j1',path.name],cwd=path.parent,encoding='utf8',capture_output=True,timeout=1200)
    dt=(time.perf_counter_ns()-start)/1e9
    if p.returncode or 'sorry' in p.stdout:
        raise RuntimeError(path.name+'\n'+p.stdout[:2500]+'\n'+p.stderr[:1300])
    return dt

def main():
    arg=argparse.ArgumentParser(description=__doc__)
    arg.add_argument('analysis',type=Path,help='Original public analysis folder, containing data/')
    arg.add_argument('--out',type=Path,default=ROOT/'results')
    arg.add_argument('--lean',default='lean',help='Lean 4.19.0 executable')
    arg.add_argument('--rounds',type=int,default=3)
    args=arg.parse_args()
    exe=str(Path(args.lean).resolve()) if args.lean!='lean' else args.lean
    assert args.rounds>0
    cases=make_cases(args.analysis)
    print('Prepared',len(cases),'round-trip cases.',flush=True)
    timing=args.out/'timings'
    timing.mkdir(exist_ok=True,parents=True)
    write_csv(timing/'cases.csv',[dict(item=i,proof=p,certificate=label,coordinates=len(probes)-1,
              first_difference_1_based=first or '',staged_coordinates=first or len(probes)-1,
              staged_needs_full=int(not first)) for i,p,label,first,probes,_ in cases])
    metadata=dict(method='subprocess wall clock, one thread, a single Lean file per route and repetition',
                  python=platform.python_version(),platform=platform.system()+' '+platform.release(),
                  architecture=platform.machine(),items=len(cases),rounds=args.rounds,
                  full_certificates=len(cases),all_candidate_coordinates=sum(len(a[4])-1 for a in cases),
                  staged_candidate_coordinates=sum(a[3] or len(a[4])-1 for a in cases),
                  staged_full_certificates=sum(not a[3] for a in cases),source_sha256={})
    measures=[]
    with tempfile.TemporaryDirectory(dir=timing) as temp:
        paths={}
        for route in (*ROUTES,'empty'):
            path=Path(temp)/(route.capitalize()+'.lean')
            path.write_text(source(cases,route),encoding='utf8',newline='\n')
            paths[route]=path
            metadata['source_sha256'][route]=digest(path.read_bytes())
        version=subprocess.check_output([exe,'--version'],encoding='utf8').strip()
        assert '4.19.0' in version
        metadata['lean']=version
        metadata['warmup_import_seconds']=timed(exe,paths['empty'])
        write_json(timing/'protocol.json',metadata)
        for j in range(args.rounds):
            split=j%len(ROUTES)
            order=list(ROUTES[split:]+ROUTES[:split])
            if (j//len(ROUTES))%2:order.reverse()
            for pos,route in enumerate(['empty']+order):
                dt=timed(exe,paths[route])
                row=dict(round=j+1,position=pos,route=route,wall_seconds=round(dt,6))
                measures.append(row)
                write_csv(timing/'raw.csv',measures)
                print(row,flush=True)
    summary=[]
    for route in ['empty',*ROUTES]:
        ts=[a['wall_seconds'] for a in measures if a['route']==route]
        dt=statistics.median(ts)
        summary.append(dict(route=route,repeats=len(ts),min_s=min(ts),median_s=dt,max_s=max(ts),
                            median_amortized_ms_per_item=round(dt*1000/len(cases),4) if route!='empty' else ''))
    write_csv(timing/'summary.csv',summary)
    print(summary)

if __name__=='__main__':main()

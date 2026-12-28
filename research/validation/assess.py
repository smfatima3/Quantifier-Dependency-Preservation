"""Primary grade uses exact truth functions independent of the probe readings.
Lean elaboration is mandatory. Lean certificate success is reported separately.
"""
import csv,re,time,tempfile,collections
from ledger import *
from preflight import *
FENCE=chr(96)*3
PAT=FENCE+r"(?:lean4?)?[ \t]*\n(.*?)\n?"+FENCE
def extract(text):
    t=text.strip()
    if not t:return 'empty',''
    match=re.fullmatch(PAT,t,re.S|re.I)
    if match and t.count(FENCE)==2:return 'strict',' '.join(match[1].split())
    if t.count(FENCE)==2:
        block=re.search(PAT,t,re.S|re.I)
        if block:return 'block',' '.join(block[1].split())
    return 'strict',' '.join(t.split())
def safe(t,s):
    # No comments, commands, strings, tactic markers, escapes or statement separators.
    if not (0<len(t)<=1500) or not re.fullmatch(r"[A-Za-z0-9₀-₉'∀∃:,()¬∧∨→↔=≠ ]+",t):return False
    words={'R','Bool','Prop','True','False','true','false','forall','fun','Not','And','Or','Iff'}
    if s['has_s']:words.add('S')
    return all(a in words or re.fullmatch(r"[a-z](?:[0-9₀-₉']*)",a) for a in re.findall(r"[A-Za-z0-9₀-₉']+",t))
def elaborate(pairs):
    # Every declaration lives on one line. Remove all lines with elaboration errors,
    # then export only from a new, successful compiler pass.
    kept=dict(pairs); answers={}
    while kept:
        keys=list(kept)
        defs={i:decl(i,*kept[k]) for i,k in enumerate(keys)}
        if not kept:break
        with tempfile.TemporaryDirectory() as d:
            f=Path(d)/'Type.lean'
            f.write_text('import Std\nset_option autoImplicit false\nset_option linter.unusedVariables false\n'+'\n'.join(defs.values())+'\n',encoding='utf8')
            try:r=subprocess.run(['lean',str(f)],encoding='utf8',capture_output=True,timeout=160)
            except subprocess.TimeoutExpired:
                if len(kept)==1:answers[keys[0]]='timeout';break
                k=len(keys)//2
                for ss in (keys[:k],keys[k:]):answers.update(elaborate({i:kept[i] for i in ss}))
                break
        msg=r.stdout+'\n'+r.stderr
        if r.returncode:
            bad={int(n)-4 for n in re.findall(r'Type\.lean:(\d+):\d+: error',msg)}
            if not bad or not bad<=set(defs):raise RuntimeError(msg[-1600:])
            for i in bad:answers[keys[i]]='invalid';del kept[keys[i]]
            continue
        ast=export(defs,timeout=300)
        for i,k in enumerate(keys):answers[k]=ast[i]
        break
    return answers
def assess(s,ast,gold):
    # Never declare a change just because a proof search failed.
    try:
        truth=exact(s,gold,ast)
        if not truth['equivalent']:
            for a,k in [(gold,'gold_truth'),(ast,'candidate_truth')]:
                assert evaluate(a,5,s['has_s'],truth['R'],truth['S'])==truth[k]
        bits=word(s,ast)
        uniform=word(s,ast,True) if s['form']=='negative' else bits
    except (ValueError,RuntimeError,MemoryError,RecursionError) as ex:
        return dict(label='unresolved',detail=type(ex).__name__+' '+str(ex)[:130])
    target=s['bits']+s['constants']
    if truth['equivalent']:assert bits==uniform==target
    return dict(label='equivalent' if truth['equivalent'] else 'different',target=target,
                observed=bits,uniform_observed=uniform,miss5=int(bits[:5]==target[:5]),
                miss7=int(bits==target),uniform_match5=int(uniform[:5]==target[:5]),
                uniform_match7=int(uniform==target),**truth)
def decision_tree(ns,table):
    if len(set(table))==1:return 'True' if table[0]=='1' else 'False'
    mid=len(table)//2
    left,right=decision_tree(ns[1:],table[:mid]),decision_tree(ns[1:],table[mid:])
    if left==right:return left
    return '(if '+ns[0]+' = true then '+right+' else '+left+')'
def predicate(table,n):
    names=['x'+str(i) for i in range(n)]
    return '(fun '+' '.join(names)+' => '+decision_tree(names,table)+')'
def proof(s,t,out):
    head=decl(0,s,s['gold'])+'\n'+decl(1,s,t)+'\n'
    args='R S' if s['has_s'] else 'R'
    simp='simp [item0, item1, Bool.forall_bool, Bool.exists_bool, and_comm, and_left_comm, and_assoc, or_comm, or_left_comm, or_assoc]'
    if out['label']=='equivalent':
        return head+f"example {s['signature']} : item0 {args} ↔ item1 {args} := by\n  first | rfl | solve | "+simp
    arg=predicate(out['R'],6)+(' '+predicate(out['S'],1) if s['has_s'] else '')
    return head+f'example : ¬ (item0 {arg} ↔ item1 {arg}) := by\n  '+simp
def file_text(group):
    return ('import Std\nset_option autoImplicit false\nset_option linter.unusedVariables false\nset_option maxHeartbeats 1500000\n'+
            '\n'.join(f"namespace V{k}\n{v}\nend V{k}" for k,v in group)+'\n')
def certify(group,out,manifest=None):
    if not group:return set()
    src=file_text(group)
    with tempfile.TemporaryDirectory() as d:
        tmp=Path(d)/'Examples.lean';tmp.write_bytes(src.encode())
        try:
            r=subprocess.run(['lean',str(tmp)],encoding='utf8',capture_output=True,timeout=180)
            ok=r.returncode==0 and 'sorry' not in r.stdout+r.stderr
        except subprocess.TimeoutExpired:ok=False
    if ok:
        h=sha(src.encode())
        (out/(h+'.lean')).write_bytes(src.encode())
        if manifest is not None:manifest[h+'.lean']=h
        return {i for i,_ in group}
    if len(group)==1:return set()
    n=len(group)//2
    return certify(group[:n],out,manifest)|certify(group[n:],out,manifest)
def csvfile(p,rows):
    with p.open('w',encoding='utf8',newline='') as f:
        w=csv.DictWriter(f,fieldnames=list(dict.fromkeys(k for q in rows for k in q)))
        w.writeheader();w.writerows(rows)
def summary(rows):
    result=[]
    for m in [*MODELS,'micro']:
        for view in ['strict','single_block']:
            for key in ['all',*FORMS,'empty','mixed','full',*['size'+str(i) for i in range(6)]]:
                for scope in ['exact','lean_certificate']:
                    a=[r for r in rows if (m=='micro' or m==r['model']) and key in ('all',r['form'],r['stratum'],'size'+str(r['visible']))]
                    used=[r for r in a if view=='single_block' or r['reader']=='strict']
                    judged=[r for r in used if r['label'] in ('equivalent','different') and (scope=='exact' or r['certificate'])]
                    w=[r for r in judged if r['label']=='different']
                    n=len(w);b=sum(r['miss5'] for r in w);c=sum(r['miss7'] for r in w)
                    result.append(dict(model=m,reader=view,subset=key,reference=scope,scheduled=len(a),
                        english_empty=sum(r['english_empty'] for r in a),source_echo=sum(r['source_echo'] for r in a),typed=sum(r['typed'] for r in used),equivalent=len(judged)-n,different=n,
                        no_verdict=len(a)-len(judged),miss5=b,additional=b-c,miss7=c,
                        uniform_miss5=sum(r['uniform_match5'] for r in w),uniform_miss7=sum(r['uniform_match7'] for r in w),
                        delta_detection_pp=round(100*(b-c)/n,3) if n else 'NA',fraction_missed_recovered=round((b-c)/b,6) if b else 'NA'))
    return result
def grade(run):
    pairs=complete(run)
    out=run/'analysis';out.mkdir(exist_ok=True)
    cert=out/'certificates';cert.mkdir(exist_ok=True)
    gold=verify(); rows=[]; work={}
    checkpoint=out/'resume';checkpoint.mkdir(exist_ok=True)
    source_hash=evidence(pairs)
    proofs={}
    for i,(m,s,en,ans) in enumerate(pairs):
        reader,t=extract(ans['answer'])
        row=dict(index=i,model=m,id=s['id'],form=s['form'],visible=s['visible'],
              stratum='empty' if s['visible']==0 else 'full' if s['visible']==5 else 'mixed',
              english_empty=int(not en['answer']),source_echo=int(''.join(s['gold'].split()) in ''.join(en['answer'].split())),
              reader=reader,stop=ans['reason'],english_stop=en['reason'],gold=s['gold'],candidate=t,typed=0,certificate=0,
              label='empty' if not t else 'unsupported')
        if safe(t,s):work[i]=(s,t)
        rows.append(row)
    for start in range(0,512,32):
        fp=checkpoint/f'{start:03d}.json'
        if fp.exists():
            prev=json.loads(fp.read_bytes())
            body=prev['data']
            assert prev['sha256']==sha(canonical(body))
            if body['source_hash']==source_hash and all((cert/name).is_file() and sha((cert/name).read_bytes())==h for name,h in body['proofs'].items()):
                assert [r['index'] for r in body['rows']]==list(range(start,start+32))
                rows[start:start+32]=body['rows']
                proofs.update(body['proofs'])
                print('Already graded',start+32,'/512',flush=True)
                continue
        chunk={i:p for i,p in work.items() if start<=i<start+32}
        proofset=[]
        for i,ast in elaborate(chunk).items():
            if isinstance(ast,str):
                rows[i]['label']=ast;continue
            s,t=work[i]
            rows[i].update(typed=1,**assess(s,ast,gold[s['id']]))
            if rows[i]['label'] in ('equivalent','different'):proofset.append((i,proof(s,t,rows[i])))
        batch_proofs={}
        for i in certify(proofset,cert,batch_proofs): rows[i]['certificate']=1
        save(fp,dict(rows=rows[start:start+32],source_hash=source_hash,proofs=batch_proofs))
        proofs.update(batch_proofs)
        print('Graded',start+32,'/512',flush=True)
        csvfile(out/'progress.csv',rows[:start+32])
    counts=summary(rows)
    csvfile(out/'cases.csv',rows);csvfile(out/'summary.csv',counts)
    (out/'complete.json').write_bytes(canonical(dict(hash=protocol_hash(),scheduled=512,
        verified_records=1024,certified=sum(r['certificate'] for r in rows),cases=sha((out/'cases.csv').read_bytes()),
        evidence=source_hash,proofs=proofs,lean_version=lean_version(),
        summary=sha((out/'summary.csv').read_bytes()))))
    for row in counts:
        if row['subset']=='all' and row['reader']=='strict' and row['reference']=='exact':print(row)
if __name__=='__main__':
    if not __debug__:raise RuntimeError('Assertions must be enabled.')
    grade(Path(sys.argv[1]))

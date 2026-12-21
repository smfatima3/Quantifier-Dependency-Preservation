"""Validate the ledgers and score every scheduled output. Requires only Python and Lean."""
import csv
import json
import re
import sqlite3
import sys
from collections import Counter,defaultdict
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path
from statistics import median
import judge
import study

def write_table(path,rows):
    with path.open("w",newline="",encoding="utf8") as f:
        w=csv.DictWriter(f,fieldnames=list(rows[0]));w.writeheader();w.writerows(rows)

def scope_label(s,x):
    if "m" not in s:return "NA"
    binders=[]
    name=r"[a-z][0-9₀-₉']*"
    head=re.compile(r"^(∀|∃|forall\b|exists\b)\s*\(?\s*("+name+r"(?:\s+"+name+r")*)\s*:\s*Bool\s*\)?\s*,\s*")
    while match:=head.match(x):
        binders.extend((v,match[1] in ("∃","exists")) for v in match[2].split())
        x=x[match.end():]
    if len(binders)!=s["m"]+1 or len(set(v for v,e in binders))!=len(binders) or sum(e for v,e in binders)!=1:return "U"
    tokens=re.findall(name+r"|[A-Z]|[¬∧→]|[^\s()]",x)
    if tokens.count("R")!=1:return "U"
    start=tokens.index("R")+1
    args=tokens[start:start+len(binders)]
    if len(args)!=len(binders) or set(args)!={v for v,e in binders}:return "U"
    wi=0 if s["family"]=="first-argument witness" else s["m"]
    goldargs=list(s["names"]);goldargs.insert(wi,s["w"])
    names=dict(zip(args,goldargs))
    normalized=[names.get(v,v) for v in tokens]
    if normalized!=re.findall(name+r"|[A-Z]|[¬∧→]|[^\s()]",s["matrix"]):return "U"
    ex=next(i for i,(v,e) in enumerate(binders) if e)
    if binders[ex][0]!=args[wi]:return "U"
    inputs=[v for i,v in enumerate(args) if i!=wi]
    return "F" if {inputs.index(v) for v,_ in binders[:ex]}==set(s["d"]) else "W"

def semantic_scores(cases,out):
    folder=out/"proofs";folder.mkdir(exist_ok=True)
    path=out/"semantic-cache.json";cache=json.loads(path.read_text()) if path.exists() else {}
    cases={h:v for h,v in cases.items() if h not in cache}
    def attempt(jobs):
        def chunk(js):
            programs=[judge.combine(s,x,proof) for h,s,x,proof in js]
            return zip(js,judge.batch(programs),strict=True)
        chunks=[jobs[i:i+14] for i in range(0,len(jobs),14)]
        with ThreadPoolExecutor(max_workers=2) as pool:
            for group in pool.map(chunk,chunks):
                for (h,s,x,proof),state in group:
                    if state=="ok":yield h,judge.certify(folder,s,x,proof)
    for h,cert in attempt([(h,s,x,judge.equality(s)) for h,(s,x) in cases.items()]):cache[h]=["F",cert]
    study.save(path,cache)
    tries={h:iter(judge.trials(s) if "m" in s else judge.fixture(s)) for h,(s,x) in cases.items() if h not in cache}
    while tries:
        jobs=[]
        for h in list(tries):
            instance=next(tries[h],None)
            if instance is None:cache[h]=["U",""];del tries[h];continue
            s,x=cases[h];jobs.append((h,s,x,judge.witness(s,instance)))
        for h,cert in attempt(jobs):cache[h]=["W",cert];del tries[h]
        study.save(path,cache)
    used=sorted({r[1] for r in cache.values() if r[1]})
    for pos in range(0,len(used),16):
        programs=[]
        for h in used[pos:pos+16]:
            b=(folder/(h+".lean")).read_bytes();assert study.digest(b)==h and b.decode().startswith(judge.PRE)
            programs.append(b.decode()[len(judge.PRE):])
        assert all(v=="ok" for v in judge.batch(programs)),"Independent certificate replay failed"
    return cache

def main(root,assets):
    plan=json.loads((root/"plan.json").read_text());bank=json.loads((assets/"bank.json").read_text())
    base={s["id"]:s for s in bank["core"]+bank["external"]};alt={s["id"]:s for s in bank["renamed"]}
    table=[];cases={};metadata={};calls={}
    logs={}
    for model in plan["models"]:
        if not (root/(model+"-done.json")).exists():raise RuntimeError(model+" is incomplete; resume the model cell.")
        with sqlite3.connect(root/(model+".sqlite")) as db:
            assert db.execute("pragma integrity_check").fetchone()==("ok",)
            logs[model]=dict(db.execute("select key,answer from links join calls using(hash)"))
            calls[model]=dict(requests=len(logs[model]),unique=db.execute("select count(*) from calls").fetchone()[0],
                              reached_total_limit=db.execute("select sum(truncated) from calls").fetchone()[0])
    for t in plan["tasks"]:
        key=t["key"];model=t["model"];s=(alt if t["variant"]=="names" else base)[t["sid"]]
        run=json.loads((root/(model+"-records")/(key.replace("/","_")+".json")).read_text())
        assert all(run[k]==v for k,v in t.items()) and len(run["trace"])==t["rounds"]
        metadata[key]=(run["initial_mem"],run["metadata"])
        current=study.initial(s,t)
        for i,r in enumerate(run["trace"],1):
            prefix=key+f"/{i}/";links=logs[model]
            assert r["lean"]==links.get(prefix+"lean_retry",links.get(prefix+"lean",""))
            assert r["english"]==links.get(prefix+"english_retry",links.get(prefix+"english",""))
            assert r["round"]==i and r["input"]==current and (t["arm"]=="Copy" or r["tokens"]<=t["b"])
            if t["condition"]!="rolling" or i==1:assert r["memory"]==run["initial_mem"]
            x=judge.clean(r["lean"]);tag="";typed=r["validity"]=="typed"
            if typed:
                tag=study.digest(judge.defs(s,x).encode());cases[tag]=(s,x);current=x
            dep=scope_label(s,x) if typed else ("NA" if "m" not in s else r["validity"])
            table.append(t|dict(round=i,compiled=int(typed),validity=r["validity"],dependency=dep,whole=r["validity"],cert="",tag=tag,tokens=r["tokens"]))
    for t in plan["tasks"]:
        if t["arm"]!="D":continue
        k=t["key"];mem,meta=metadata[k]
        assert meta["kept"]==metadata[k.replace("/D/","/E/")][1]["kept"]
        if t["block"] in ("direct","scaffold") and "minus_edge" not in t["condition"]:
            dropped=metadata[k+"_minus_edge"][1]["kept"];edge="edge"+str(base[t["sid"]]["edge"])
            assert edge in meta["kept"] and set(dropped)==set(meta["kept"])-{edge}
            assert mem==metadata[k.rsplit("/",1)[0]+"/"+t["condition"].replace("memory","conflict")][0]
    out=root/"analysis";out.mkdir(exist_ok=True)
    labels=semantic_scores(cases,out)
    for r in table:
        tag=r.pop("tag")
        if tag:r["whole"],r["cert"]=labels[tag]
    write_table(out/"checkpoints.csv",table)
    traj=[];groups=defaultdict(list)
    for r in table:groups[r["key"]].append(r)
    for k,rs in groups.items():
        fields={f:rs[0][f] for f in ("key","model","block","sid","arm","b","variant","condition")}
        labs="".join(r["whole"] for r in rs)
        traj.append(fields|dict(rounds=len(rs),labels=labs,all_compiled=int(all(r["compiled"] for r in rs)),any_F=int("F" in labs),
            all_F=int(set(labs)=={"F"}),dep_all_F=int(all(r["dependency"]=="F" for r in rs)),initial_tokens=rs[0]["tokens"]))
    write_table(out/"trajectories.csv",traj)
    grouped=defaultdict(dict)
    cols=("model","block","b","variant","condition","arm")
    for r in traj:grouped[tuple(r[c] for c in cols)][r["sid"]]=r
    summary=[];pairs=[]
    for key,byid in grouped.items():
        rs=list(byid.values());counts=Counter("".join(r["labels"] for r in rs));model,block,b,v,c,arm=key
        summary.append(dict(zip(cols,key))|dict(sources=len(rs),checkpoints=sum(counts.values()),all_compiled=sum(r["all_compiled"] for r in rs),
            dep_all_F=sum(r["dep_all_F"] for r in rs) if block!="transfer" else "",all_F=sum(r["all_F"] for r in rs),
            any_F=sum(r["any_F"] for r in rs),median_record_tokens=median(r["initial_tokens"] for r in rs),**{q:counts[q] for q in "FWUI"}))
        comps=[]
        if arm=="D":
            comps.extend((model,block,b,v,c,a) for a in ("E","Lean",*study.BASELINES))
        if block in ("direct","scaffold") and arm in ("D","E") and "minus_edge" not in c:
            comps.append((model,block,b,v,c+"_minus_edge",arm))
        if block in ("direct","scaffold") and c.startswith("memory"):comps.append((model,block,b,v,c.replace("memory","conflict"),arm))
        if block=="scaffold" and arm!="Copy":
            comps.extend([(model,"direct",b,v,c,arm),(model,block,b,v,c.replace("_minus_edge",""),"Copy")])
        if block=="transfer" and c=="fixed":comps.append((model,block,b,v,"rolling",arm))
        if block=="robustness":comps.append((model,"budget",b,"base",c,arm))
        if block=="budget" and b in (32,128):comps.append((model,block,64,v,c,arm))
        for other in comps:
            if other not in grouped:continue
            ids=sorted(byid.keys() & grouped[other].keys());metric="any_F" if c=="injected" else "all_F"
            discord=Counter((byid[i][metric],grouped[other][i][metric]) for i in ids)
            pairs.append(dict(first=str(key),second=str(other),metric=metric,n=len(ids),both=discord[1,1],first_only=discord[1,0],second_only=discord[0,1],neither=discord[0,0],difference_pp=100*(discord[1,0]-discord[0,1])/len(ids)))
    write_table(out/"group_summary.csv",summary);write_table(out/"paired.csv",pairs)
    study.save(out/"complete.json",dict(scope=plan["scope"],models=plan["models"],trajectories=len(traj),checkpoints=len(table),
        whole=Counter(r["whole"] for r in table),calls=calls,certificates=len({r["cert"] for r in table if r["cert"]})))
    print((out/"complete.json").read_text(),flush=True)

if __name__=="__main__": main(Path(sys.argv[1]),Path(sys.argv[2]))

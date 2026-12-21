"""Frozen paired design and encoders for the two-model Colab study."""
import hashlib
import json
import random
import re
from pathlib import Path

from judge import clean, sig

MODELS = {'qwen': ['Qwen/Qwen2.5-Coder-7B-Instruct', 'c03e6d358207e414f1eca0bb1891e29f1db0e242'], 'internlm': ['internlm/internlm2-math-plus-7b', '2565e424cc6f83358e7a5aa19b639205fcdd173d'], 'rho': ['microsoft/rho-math-7b-v0.1', '2a5cde912e9d19b54399a86e5e788a7c13531299'], 'deepseek': ['deepseek-ai/deepseek-math-7b-instruct', '0a5828f800a36df0fd7f0ed581b983246c0677ff']}
FROZEN=("qwen","internlm")
NEW=("rho","deepseek")
BASELINES=("TC_ordered","SCH_state","EffComp_retrained","Frequency")
CORE=("D","E","Lean")
SYSTEM="You translate mathematical statements. Memory describes the intended statement. Use it when resolving discrepancies."
DIRECT="Reconstruct the intended Lean 4 proposition from the available evidence. Return only the expression, using explicitly typed binders and elementary logical notation."
EN="Translate the current Lean proposition into precise English in at most four sentences. Preserve scope, arguments, conditions and negations. Return English alone."
BACK="Translate the current English into a Lean 4 proposition of type Prop. Return only the expression, using the public parameters. Use explicitly typed binders and elementary logical notation."

def make_plan(bank,scope):
    assert scope=="moderate"
    tasks=[]
    def add(block,s,arms,cap,variant,conditions):
        for model in MODELS:
            for arm in arms:
                for condition,rounds in conditions:
                    fields=(model,block,s["id"],arm,str(cap),variant,condition)
                    tasks.append(dict(key="/".join(fields),model=model,block=block,sid=s["id"],arm=arm,
                                      b=cap,variant=variant,condition=condition,rounds=rounds))
    for i,s in enumerate(bank["core"]):
        if i not in (0,2,4,5,6,7,8,9,10,11,13,15):continue
        direct=[(x,1) for x in ("memory","conflict","memory_minus_edge","conflict_minus_edge")]
        add("scaffold",s,("D","E"),64,"base",direct)
        add("scaffold",s,("Copy",),64,"base",direct[:2])
        add("direct",s,("D","E"),64,"base",direct)
        if i in (0,4,5,6,9,10,11,15):
            for cap in (32,64,128):
                add("budget",s,CORE+BASELINES if cap==64 else CORE,cap,"base",[("natural",6),("injected",2)])
        if s["id"] in {a["id"] for a in bank["renamed"]}:
            for v in ("names","order","prompt"):add("robustness",s,CORE,64,v,[("natural",6)])
    for i,s in enumerate(bank["external"]):
            if i not in (0,1,7,9,10,14,18,22,24,26,30,31):continue
            add("transfer",s,("D","E"),64,"base",[("fixed",6)]+([("rolling",6)] if i%3==0 else []))
    assert len({t["key"] for t in tasks})==len(tasks)
    return dict(models=MODELS,scope=scope,tasks=tasks)

def scaffold(s):
    # A public order independent of scope, reference and changed coordinate.
    tokens=[f"∀ {n} : Bool," for n in s["names"]]+[f"∃ {s['w']} : Bool,"]
    random.Random("binder-inventory-v1/"+s["id"]).shuffle(tokens)
    return ("Use each binder fragment exactly once. The fragments are listed in shuffled order. "
            "Choose their order to express the intended dependency, then supply the relation body. "
            "Return a complete Lean proposition. Binder fragments:\n"+"\n".join(tokens))

def record(s,t,count,baseline,writer,selector):
    arm=t["arm"];cap=t["b"];fs=s["facts"];v=t["variant"]
    if arm=="Copy":return "Reference Lean:\n"+s["gold"],{"full_reference":True,"budget_exempt":True}
    if arm in BASELINES:
        return baseline.encode(arm,s,cap,count,writer,selector)
    if arm=="Lean":
        chunks=s["gold"].split(", ")
        if v=="order":
            k=next(i for i,c in enumerate(chunks) if c.startswith("∃"))
            chunks=chunks[:k][::-1]+chunks[k:k+1]+chunks[k+1:-1][::-1]+chunks[-1:]
        for n in range(len(chunks),-1,-1):
            value="Memory:\n"+", ".join(chunks[:n])+(" […]" if n<len(chunks) else "")
            if count(value)<=cap:return value,{"literal_fit":n==len(chunks)}
    def render(ids,col):
        return "Memory:\n"+" ".join(fs[i][col] for i in sorted(ids,reverse=v=="order"))
    priority=list(range(len(fs)))
    if "m" in s:
        edge=2+s["edge"];priority=[edge,0]+[i for i in priority if i not in (edge,0,1)]+[1]
    kept=[]
    for i in priority:
        if max(count(render(kept+[i],col)) for col in (1,2))<=cap:kept.append(i)
    if "m" in s:
        assert edge in kept
        if "minus_edge" in t["condition"]:kept.remove(edge)
    return render(kept,1 if arm=="D" else 2),{"kept":[fs[i][0] for i in sorted(kept)]}

def initial(s,t):
    if t["condition"].startswith("memory"):return ""
    if t["condition"].startswith("conflict") or t["condition"]=="injected":return s["wrong"]
    return s["gold"]

def prompt(t,s,mem,ins,current):
    return "Public Lean parameters: "+sig(s)+".\n"+ins+"\n\n"+mem+("\n\nCurrent input:\n"+current if current else "")

def english_ok(v):
    # English cannot be a Lean code block. All archived Qwen responses also pass this rule.
    bad = re.search(chr(96)*3 + r"|<\|(?:im_start|im_end)\|>|^\s*(?:import\s+|lemma\s+|example\s*[:(]|namespace\s+)",v,re.I|re.M)
    return not bad and bool(re.search("[A-Za-z]{2,}",v)) and not clean(v).startswith(("∀","∃","def ","theorem "))

def digest(b):return hashlib.sha256(b).hexdigest()

def save(p,value):
    temp=p.with_suffix(".tmp");temp.write_text(json.dumps(value,ensure_ascii=False,indent=1),encoding="utf8");temp.replace(p)

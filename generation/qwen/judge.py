"""Lean type checks and positive evidence for semantic outcomes."""
import hashlib
import re
import subprocess
import tempfile
from pathlib import Path

PRE="import Std\nset_option autoImplicit false\nset_option linter.unusedVariables false\nset_option maxHeartbeats 125000\n"


def clean(raw):
    fence=chr(96)*3
    m=re.fullmatch(fence+r"(?:lean4?)?[ \t]*\n(.*?)\n?"+fence,raw.strip(),re.S|re.I)
    return " ".join((m[1] if m else raw).split())


def admitted(x,s):
    if not x or "--" in x or len(x)>1800: return False
    lex=re.findall(r"[\w']+|[^\s]",x,re.UNICODE)
    public={a for a,t in s["params"]}
    words={"Bool","Prop","Nat","Int","True","False","true","false","forall","exists","fun","Not","And","Or","Iff"}
    symbols=set("∀∃:,()¬∧∨→↔=≠<>≤≥+-*∈⟨⟩")
    return all(a in words or a in public or a in symbols or re.fullmatch(r"[a-z](?:[0-9₀-₉']*)|[0-9]+",a) for a in lex)


def sig(s):
    return " ".join(f"({n} : {t})" for n,t in s["params"])


def param_names(s):
    return " ".join(n for n,_ in s["params"])


def defs(s,x):
    return f"def gold {sig(s)} : Prop := ({s['gold']})\ndef candidate {sig(s)} : Prop := ({x})\n"


def trials(s):
    if "m" not in s:
        return
    ns=[f"v{i}" for i in range(s["m"]+1)]
    wi=0 if s["family"]=="first-argument witness" else s["m"]
    args=[v for i,v in enumerate(ns) if i!=wi]
    for body in ["True","False",*[f"{ns[wi]} {op} {a}" for a in args for op in ("=","≠")],f"{ns[wi]} = false"]:
        r="(fun "+" ".join(ns)+" => "+body+")"
        for extra in ([" (fun _ => True)"," (fun _ => False)"] if len(s["params"])==2 else [""]):
            yield r+extra


def fixture(s):
    if "m" in s: return
    for i in range(5):
        xs=[]
        for name,t in s["params"]:
            if t=="Int": v=["0","1","(-1)","2","0"][i]
            elif t=="Int → Int": v=["(fun z => z)","(fun _ => 0)","(fun z => -z)","(fun z => z+1)","(fun z => z*z)"][(i+(name=="g"))%5]
            elif t=="Int → Prop": v=["(fun _ => True)","(fun _ => False)","(fun z => z = 0)","(fun z => 0 ≤ z)","(fun z => z ≤ 0)"][i]
            elif t=="Int → Int → Prop": v=["(fun a b => a ≤ b)","(fun a b => a < b)","(fun _ _ => False)","(fun a b => a = b)","(fun a b => a+1 = b)"][i]
            elif t=="Nat → Int → Int": v=["(fun _ x => x)","(fun _ _ => 0)","(fun _ x => -x)","(fun n _ => Int.ofNat n)","(fun _ x => x+1)"][i]
            else: raise ValueError(t)
            xs.append(v)
        yield " ".join(xs)


def combine(s,x,proof):
    return defs(s,x)+proof+"\n"


def equality(s):
    names=param_names(s)
    head=f"example {sig(s)} : gold {names} ↔ candidate {names} := by\n"
    simp=("simp [gold, candidate, Bool.forall_bool, Bool.exists_bool, and_comm, and_left_comm, and_assoc, or_comm, or_left_comm, or_assoc]"
          if "m" in s else "simp [gold, candidate, and_comm, and_left_comm, and_assoc, eq_comm]")
    return head+"  first | rfl | solve | "+simp


def witness(s,instance):
    simp="simp [gold, candidate, Bool.forall_bool, Bool.exists_bool]" if "m" in s else "simp [gold, candidate] <;> omega"
    return f"example : ¬ (gold {instance} ↔ candidate {instance}) := by\n  {simp}"


def batch(programs,lean="lean"):
    """Compile independent namespace blocks and map every Lean error to its owner."""
    if not programs: return []
    chunks=[PRE]; bounds=[]; n=PRE.count("\n")
    for k,p in enumerate(programs):
        block=f"namespace B{k}\n"+p.rstrip()+f"\nend B{k}\n"
        bounds.append((n+1,n+block.count("\n"))); n=bounds[-1][1];chunks.append(block)
    with tempfile.TemporaryDirectory() as temp:
        path=Path(temp)/"Grade.lean";path.write_text("".join(chunks),encoding="utf-8")
        try:
            result=subprocess.run([lean,str(path)],capture_output=True,encoding="utf-8",errors="replace",timeout=75)
        except subprocess.TimeoutExpired:
            if len(programs)==1:return ["timeout"]
            k=len(programs)//2
            return batch(programs[:k],lean)+batch(programs[k:],lean)
    msgs=result.stdout+"\n"+result.stderr
    errors=[int(x) for x in re.findall(r"Grade\.lean:(\d+):\d+: error:",msgs)]
    if result.returncode and not errors:raise RuntimeError("Lean infrastructure: "+msgs[-700:])
    if any(not any(a<=line<=b for a,b in bounds) for line in errors):raise RuntimeError(msgs[-750:])
    return ["error" if any(a<=line<=b for line in errors) else "ok" for a,b in bounds]


def certify(path,s,x,proof):
    b=(PRE+combine(s,x,proof)).encode()
    h=hashlib.sha256(b).hexdigest()
    dest=path/(h+".lean")
    if not dest.exists(): dest.write_bytes(b)
    return h

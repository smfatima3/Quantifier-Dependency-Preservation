"""Utilities for the CPU-only secondary analyses. Python 3.11+, standard library."""
from pathlib import Path
import csv, hashlib, io, json, math, zipfile
if not __debug__:
    raise RuntimeError("Assertions are required. Do not run with -O.")
ROOT = Path(__file__).resolve().parent
ARCHIVES = {
    "evidence": ("Quantifier_memory_revision.zip", "98a8ebc52fd004955a761ef8b4372324642408b95d5324ad0859d2221e25150a"),
    "moderate": ("math4-rho-corrected-2ee266b403e2.zip", "eed4e0043ad700cde51e5bcc3039c39743ce963b611fe9042ca8f5c30b10d398"),
    "larger": ("quantifier-L4-0ea8b6a3e798-complete.zip", "35fcc50db3130dcd035850dd4a9440bc8bccdc2b43558d42cfb6971eb4ab3871"),
}
def digest(b):
    return hashlib.sha256(b).hexdigest()

def archive(data,group):
    name, sha = ARCHIVES[group]
    b = (Path(data)/name).read_bytes()
    if digest(b) != sha:
        raise ValueError("Unexpected input archive: "+name)
    return zipfile.ZipFile(io.BytesIO(b))

def rows(b):
    return list(csv.DictReader(io.StringIO(b.decode("utf-8-sig"), newline="")))

def write_csv(f,data):
    d = list(data)
    f.parent.mkdir(exist_ok=True, parents=True)
    with f.open("w", encoding="utf-8", newline="") as stream:
        writer = csv.DictWriter(stream,list(d[0]),lineterminator="\n")
        writer.writeheader()
        writer.writerows(d)

def write_json(f,data):
    f.parent.mkdir(exist_ok=True, parents=True)
    f.write_text(json.dumps(data,indent=2,ensure_ascii=False)+"\n",encoding="utf-8",newline="\n")

def exact_p(b,c):
    n=b+c
    return min(1.0, 2 * sum(math.comb(n,i) for i in range(min(b,c)+1)) / (2**n))

def holm(data,field="p_exact",out="p_holm"):
    revised=0
    group = sorted((r for r in data if r[field]!=""),key=lambda r:r[field])
    for i,r in enumerate(group):
        revised=max(revised,min(1,(len(group)-i)*r[field]))
        r[out]=revised
    for r in data:
        r.setdefault(out,"")

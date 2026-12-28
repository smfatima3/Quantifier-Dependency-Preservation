"""Rebuild the standalone Colab notebook. Python 3.11+, standard library."""
from pathlib import Path
import base64,json,io,zipfile,hashlib,textwrap,sys
base=Path(__file__).resolve().parent
p=base/'validation'
sha=lambda b:hashlib.sha256(b).hexdigest()
lock=json.loads((p/'lock.json').read_bytes())
payload=io.BytesIO()
with zipfile.ZipFile(payload,'w',8,compresslevel=9) as z:
    for name in sorted([*lock,'lock.json']):
        data=(p/name).read_bytes()
        if name in lock:assert sha(data)==lock[name]
        z.writestr(zipfile.ZipInfo(name,(2026,1,1,0,0,0)),data,compress_type=8,compresslevel=9)
raw=payload.getvalue()
cells=[]
def add(kind,s,tag):
    obj=dict(cell_type=kind,source=s.strip().splitlines(keepends=True),metadata={'id':tag},id=tag)
    if kind=='code':
        compile(s.strip(),tag,'exec')
        obj.update(outputs=[],execution_count=None)
    cells.append(obj)
def md(s,tag):add('markdown',s,tag)
def code(s,tag):add('code',s,tag)
md('''# Quantifier dependencies in mathematical translation
### Independent five-input validation · 128 statements × 4 models

**The notebook starts in Preview.** No companion ZIP, model upload, Hugging Face account or additional input file is needed. The complete bank, frozen protocol and grading code are embedded. This notebook uses Colab compute. It does not launch a Hugging Face Space.

| Mode | What Run all does |
|---|---|
| Preview | Checks the embedded files and displays the study design locally. No Drive access or generation. |
| Check CPU | Optional. On a CPU runtime, checks Lean controls and four tokenizer and model configurations. Downloads no weights. |
| Run all four | Starts or resumes all 512 real round trips on a BF16 GPU such as an L4 or A100. Each model is loaded separately. |
| Grade saved run | Reopens Drive on a CPU runtime and grades all saved responses without model libraries or weights. |
| Export only | Opens Drive and packages saved work without inference or grading. |

After you decide to start, choose **Run all four** and use **Runtime → Run all**. Authorize Drive for this notebook. The base folder is MyDrive/quantifier-memory. Use the same folder for every session. Do not start two writers at once. The cells print progress every 30 seconds during long subprocesses. Colab can still disconnect. Rerun from the top to resume. If the runtime remains connected, the last cell can also export an interrupted run.

**What this tests** · The added detection from two constant interpretations after five dependency tests. All 32 permission sets appear under each of four familiar matrix forms. These five-input cases are held out from the earlier project. The study does not claim that the cases were absent from pretraining.''','overview')
code('''# @title 1  |  Choose a mode
ACTION = "Preview" # @param ["Preview", "Check CPU", "Run all four", "Grade saved run", "Export only"]
DOWNLOAD_ZIP = False # @param {type:"boolean"}
DRIVE_FOLDER = "quantifier-memory" # @param {type:"string"}
assert ACTION in ("Preview","Check CPU","Run all four","Grade saved run","Export only")
print(ACTION)
if ACTION != "Run all four":
    print("Generation is disabled.")''','settings')
md('''### Frozen study package
The next cell contains a compressed copy of the study. It verifies the archive and file hashes before loading any code. You can read each source file in the Colab file browser after extraction. No package installation or model call occurs in this cell.''','about-embed')
boot='''# @title 2  |  Verify and open the embedded study
import os, sys, json, hashlib, base64, zipfile, io, tempfile
from pathlib import Path
if not __debug__: raise RuntimeError("Enable Python assertions.")
if sys.version_info < (3,11): raise RuntimeError("Python 3.11 or later required.")
blob = base64.b64decode((
__PAYLOAD__
),validate=True)
digest = lambda b: hashlib.sha256(b).hexdigest()
assert digest(blob) == "__SHA__"
LOCAL = (Path("/content") if Path("/content").is_dir() else Path(tempfile.gettempdir())) / "qdp-__SHORT__"
SRC = LOCAL/"protocol"
SRC.mkdir(parents=True,exist_ok=True)
with zipfile.ZipFile(io.BytesIO(blob)) as z:
    locked = json.loads(z.read("lock.json"))
    assert set(z.namelist()) == set(locked) | {"lock.json"}
    for name in z.namelist():
        assert name == Path(name).name and not (SRC/name).is_symlink()
        data = z.read(name)
        if name in locked: assert digest(data) == locked[name]
        (SRC/name).write_bytes(data)
if str(SRC) not in sys.path: sys.path.insert(0,str(SRC))
import importlib.util
for mod in ("design","ledger","package_run","colab"):
    obj = importlib.util.spec_from_file_location("qdp_session" if mod=="colab" else mod, SRC/(mod+".py"))
    lib = importlib.util.module_from_spec(obj)
    sys.modules[obj.name] = lib
    obj.loader.exec_module(lib)
if ACTION in ("Run all four","Grade saved run","Export only"):
    from google.colab import drive
    if not (Path("/content/drive")/"MyDrive").is_dir(): drive.mount("/content/drive")
    assert DRIVE_FOLDER.strip() and not Path(DRIVE_FOLDER).is_absolute() and ".." not in Path(DRIVE_FOLDER).parts
    STORE = Path("/content/drive/MyDrive")/DRIVE_FOLDER
else:
    STORE = LOCAL/"preview"
study = lib.Study(LOCAL, STORE, ACTION)
RUN = study.run
print("Sources", SRC)
print("Reference example",lib.load()[0]["gold"])
for key, (name, revision) in lib.PINS["models"].items(): print(key, name, revision[:12])'''
boot=boot.replace('__PAYLOAD__','\n'.join('    '+repr(x) for x in textwrap.wrap(base64.b64encode(raw).decode(),110))).replace('__SHA__',sha(raw)).replace('__SHORT__',sha(raw)[:12])
code(boot,'embedded')
md('''### Checks before the first weight download
The real run verifies the bank and all four adapter configurations first. Library versions are installed in private directories on the runtime. InternLM uses Transformers 4.48.3 because its published code needs the older generation interface. The other models use 4.52.4. Weights are downloaded from their pinned public revisions, one checkpoint at a time, and verified by hash. Allow roughly 20 GB of free runtime disk space and a network connection for the downloads. The notebook releases the temporary weight files after validating each model’s responses.

One round trip means one Lean-to-English request and one return request. If the English response is empty, the return is marked skipped. The total is 1,024 scheduled phase records. No pilot prompts are sent to a model.''','setup-note')
code('''# @title 3  |  Check the runtime, bank and adapters
assert study.action == ACTION, "Rerun from cell 1 after changing the mode."
study.prepare()''','prepare')
for n,(k,title) in enumerate([('qwen','Qwen2.5-Coder-7B-Instruct'),('deepseek','DeepSeek-Math-7B-Instruct'),('rho','Rho-Math-7B-v0.1'),('internlm','InternLM2-Math-Plus-7B')],4):
    code(f'''# @title {n}  |  {title}
assert study.action == ACTION
if ACTION == "Run all four": study.model("{k}")
else: print("No generation requested.")''','model-'+k)
md('''### Grading and interpretation
Use the strict reader and the exact Boolean verdicts for the primary analysis. Each model has a denominator of 128 scheduled returns, including invalid and empty ones. The conditional denominator **different** includes only typed, adjudicated differences. **miss5** counts differences that passed all five coordinates. **miss7** counts those that also passed the two constant probes. **additional** is the number rescued by the extra tests. Divide this count by **different** for the gain in detection. A zero denominator is reported as NA.

Lean elaboration and a successful Lean proof are distinct. The archive separates exact symbolic results from the subset with independently replayable Lean certificates. The pooled row reuses the same sources across models. See PROTOCOL.md in the ZIP for all prespecified measures and limitations.''','grading-note')
code('''# @title 8  |  Reconcile the ledger and grade on CPU
assert study.action == ACTION
study.grade()''','grade')
code('''# @title 9  |  Save a verified ZIP and optionally download
archive = study.archive()
print("SHA-256", digest(archive.read_bytes()))
print("Saved to", archive)
if DOWNLOAD_ZIP:
    from google.colab import files
    files.download(str(archive))
elif ACTION in ("Preview","Check CPU"):
    print("Local design only. No model results have been generated by this mode.")
else:
    print("Open the archive in Drive. Only a complete ZIP has passed the full reconciliation.")''','archive')
book=dict(cells=cells,metadata={'kernelspec':dict(display_name='Python 3',language='python',name='python3'),
    'language_info':{'name':'python'},'colab':{'name':'QDP_128_Four_Models.ipynb','provenance':[]}},nbformat=4,nbformat_minor=5)
dest=Path(sys.argv[1]) if len(sys.argv)>1 else base.parent/'outputs'/'QDP_128_Four_Models.ipynb'
dest.parent.mkdir(exist_ok=True,parents=True)
dest.write_bytes((json.dumps(book,ensure_ascii=False,indent=1)+'\n').encode())
print(dest,len(cells),'cells | SHA-256',sha(dest.read_bytes()))

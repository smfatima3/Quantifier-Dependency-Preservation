"""Regenerate elaborated syntax from the exact archived probe definitions."""
from pathlib import Path
import hashlib, json, re, subprocess, sys, tempfile, zipfile

ROOT = Path(__file__).resolve().parent
DIGEST = '98a8ebc52fd004955a761ef8b4372324642408b95d5324ad0859d2221e25150a'


def archived(archive):
    if hashlib.sha256(archive.read_bytes()).hexdigest() != DIGEST:
        raise ValueError("Expected the original quantified dependency archive")
    defs = {}
    with zipfile.ZipFile(archive) as z:
        for n in z.namelist():
            if not re.fullmatch(r'probes/Probes[0-9]+\.lean', n):
                continue
            for line in z.read(n).decode().splitlines():
                match = re.match(r'def item([0-9]+) ',line)
                if match:
                    defs[int(match[1])] = line
    if set(defs) != set(range(331)):
        raise ValueError("Missing or extra archived declarations")
    return defs


def export(defs, lean='lean', timeout=180):
    """defs maps contiguous integers from zero to trusted Lean def itemN strings."""
    lines = ['import Lean','set_option autoImplicit false','set_option linter.unusedVariables false']
    lines.extend(defs[i] for i in range(len(defs)))
    lines.append((ROOT/'Export.lean').read_text(encoding='utf8').replace('ITEM_COUNT', str(len(defs))))
    with tempfile.TemporaryDirectory() as td:
        f = Path(td)/'Study.lean'
        f.write_text('\n'.join(lines)+'\n',encoding='utf8')
        p = subprocess.run([str(lean), str(f)],cwd=td,encoding='utf8',
                           capture_output=True,timeout=timeout)
    if p.returncode:
        raise ValueError(p.stdout[-1800:] + p.stderr[-500:])
    result = {}
    for line in p.stdout.splitlines():
        if line.startswith('AST '):
            _, number, payload = line.split(' ',2)
            result[int(number)] = json.loads(payload)
    if set(result) != set(range(len(defs))):
        raise ValueError('Incomplete syntax export')
    return result


if __name__ == '__main__':
    archive = Path(sys.argv[1])
    lean = Path(sys.argv[2]).resolve() if len(sys.argv)>2 else 'lean'
    version = subprocess.check_output([str(lean),'--version'],encoding='utf8')
    if '4.19.0' not in version:
        raise RuntimeError(version)
    print(version.strip(),flush=True)
    asts = export(archived(archive),lean)
    target = ROOT/'asts.json'
    payload = json.dumps(asts,ensure_ascii=False,separators=(',',':'))+'\n'
    if target.exists() and target.read_text(encoding='utf8') != payload:
        raise ValueError('New syntax differs from the archived syntax')
    target.write_text(payload,encoding='utf8',newline='\n')
    print('Verified',len(asts),'definitions.',hashlib.sha256(payload.encode()).hexdigest())

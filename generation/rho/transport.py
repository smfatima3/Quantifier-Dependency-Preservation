"""One authenticated Gradio request. Private Space, free CPU or quota-gated ZeroGPU only.

python transport.py path/to/state.json < input.json > response.json
Use a separate interpreter with huggingface_hub 2.8.0. No automatic POST retries.
"""
from __future__ import annotations
import contextlib
import hashlib
import json
import logging
import math
import os
from pathlib import Path
import re
import sys
import time

ALLOWED = {"cpu": "cpu-basic", "gpu": "zero-a10g"}
MAX_SECONDS = 2340
DURATION = 55
BUFFER = 60


class Stop(RuntimeError):
    """Only static messages and numeric statuses should be printed."""


def need(condition, message):
    if not condition:
        raise Stop(message)


def notice(text):
    print(text, file=sys.stderr, flush=True)


def read_json(path):
    return json.loads(path.read_bytes())


def write_atomic(path, doc):
    tmp = path.with_suffix(".tmp")
    with tmp.open("wb") as f:
        f.write(json.dumps(doc, indent=2, allow_nan=False).encode())
        f.flush()
        os.fsync(f.fileno())
    tmp.replace(path)


@contextlib.contextmanager
def exclusive(path):
    with path.open("a+b") as f:
        if not f.tell():
            f.write(b".")
            f.flush()
        f.seek(0)
        if os.name == "nt":
            import msvcrt
            msvcrt.locking(f.fileno(), msvcrt.LK_NBLCK, 1)
        else:
            import fcntl
            fcntl.flock(f.fileno(), fcntl.LOCK_EX | fcntl.LOCK_NB)
        yield


def validate(state, data, folder):
    need(isinstance(state, dict) and isinstance(data, dict), "Invalid request or state JSON")
    need(set(data) == {"mode", "prompts", "cap", "kit"}, "Unexpected request fields")
    need(re.fullmatch(r"[0-9a-f]{64}", str(state.get("kit"))) and data["kit"] == state["kit"], "Input kit mismatch")
    need(re.fullmatch(r"[0-9a-f]{40}", str(state.get("commit"))), "Missing Space commit")
    need(re.fullmatch(r"[A-Za-z0-9._-]+/[A-Za-z0-9._-]+", str(state.get("repo"))), "Invalid Space name")
    need(data["mode"] in ALLOWED, "Unsupported hardware")
    need(type(data["cap"]) is int and 1 <= data["cap"] <= 160, "Out-of-range output cap")
    prompts = data["prompts"]
    need(isinstance(prompts, list) and 1 <= len(prompts) <= (32 if data["mode"] == "gpu" else 2), "Out-of-range batch size")
    need(all(isinstance(p, str) and len(p) < 10000 and p.startswith("<s>Question: ")
             and p.endswith("\n\nAnswer:") for p in prompts), "Invalid prompt shape")
    if data["mode"] == "gpu":
        gate = folder / "cpu.json"
        need(gate.is_file(), "The CPU report is missing. GPU blocked.")
        raw = gate.read_bytes()
        cpu = json.loads(raw)
        if "cpu_sha256" in state:
            need(hashlib.sha256(raw).hexdigest() == state["cpu_sha256"], "CPU report changed after GPU request")
        need(cpu.get("passed") is True and cpu.get("kit_sha256", cpu.get("kit")) == state["kit"],
             "A passing CPU check for this exact kit is required. GPU blocked.")


def field(value):
    return getattr(value, "value", value)


def verify_space(api, state, mode):
    repo = state["repo"]
    owner = api.whoami()["name"]
    need(repo.split("/")[0] == owner == state.get("owner", owner), "Space owner differs from the signed-in account")
    info = api.space_info(repo)
    need(info.id == repo and info.private is True and info.sdk == "gradio", "Private matching Gradio Space required")
    need(getattr(info, "author", None) in (None, owner), "Unexpected remote Space owner")
    need(not getattr(info, "disabled", False), "Space disabled")
    need(info.sha == state["commit"], "Remote Space commit changed")
    runtime = api.get_space_runtime(repo)
    need(field(runtime.stage) == "RUNNING", "Wait for the private Space to enter RUNNING state")
    need(field(runtime.hardware) == ALLOWED[mode] and field(runtime.requested_hardware) in (None, ALLOWED[mode]),
         "Space hardware is not the exact free hardware requested")
    running_sha = (getattr(runtime, "raw", None) or {}).get("sha")
    need(not running_sha or running_sha == state["commit"], "A different Space commit is still running")
    subdomain = str(getattr(info, "subdomain", "") or "").lower()
    host = str(getattr(info, "host", "") or "").lower().rstrip("/")
    if not host and subdomain:
        host = subdomain + ".hf.space"
    if not host.startswith("https://"):
        host = "https://" + host
    match = re.fullmatch(r"https://([a-z0-9][a-z0-9-]*)\.hf\.space", host)
    need(match and (not subdomain or match[1] == subdomain), "Unexpected Space hostname")
    return host + "/gradio_api/call/infer"


def read_quota(api):
    q = api.get_zero_gpu_quota()
    remaining = q.remaining
    need(type(remaining) in (int, float) and math.isfinite(remaining)
         and 0 <= remaining <= q.base, "No usable included ZeroGPU quota")
    need(not q.overquota_used, "Over-quota usage detected. Refusing further requests.")
    return math.floor(remaining)


def reserve(api, journal, state):
    q = read_quota(api)
    doc = read_json(journal) if journal.exists() else dict(repo=state["repo"], kit=state["kit"], calls=[])
    need(doc["repo"] == state["repo"] and doc["kit"] == state["kit"], "Quota ledger belongs to a different run")
    calls = doc["calls"]
    need(isinstance(calls, list) and all(type(c["cost"]) is int and c["cost"] >= 1 for c in calls),
         "Quota journal is inconsistent")
    if calls:
        last = calls[-1]
        # An update can become visible only after the previous client exits.
        if last["status"] == "awaiting_delta" and q < last["before"]:
            last.update(status="confirmed", after=q, cost=last["before"] - q)
            write_atomic(journal, doc)
    spent = sum(c["cost"] for c in calls)
    notice(f"ZeroGPU {q}s included remaining, {spent}s charged or reserved by this run, requesting up to {DURATION}s")
    need(q >= DURATION + BUFFER, "Included quota low. Stopping before a potential charge.")
    need(spent + DURATION <= MAX_SECONDS, "Local ZeroGPU spending cap reached. Progress retained.")
    calls.append(dict(before=q, cost=DURATION, status="reserved", time=int(time.time())))
    write_atomic(journal, doc)
    return doc


def settle(api, journal, doc):
    last = doc["calls"][-1]
    try:
        q = read_quota(api)
        if q == last["before"]:
            time.sleep(1)
            q = read_quota(api)
        if q < last["before"]:
            last.update(status="confirmed", after=q, cost=last["before"] - q)
        elif q == last["before"]:
            last.update(status="awaiting_delta", after=q)
        else:
            last.update(status="quota_reset", after=q)
        write_atomic(journal, doc)
        notice(f"ZeroGPU now {q}s included remaining, {last['cost']}s counted for this batch")
    except Exception:
        # The pre-POST reservation is durable. Return completed model outputs.
        notice("Quota update unavailable. Full duration stays reserved until the next check.")


def event_result(lines):
    event, data = "", []
    for line in lines:
        if line.startswith("event:"):
            event = line[6:].strip()
        elif line.startswith("data:"):
            data.append(line[5:].lstrip())
        elif line == "":
            if event == "complete":
                return unpack(data)
            if event == "error":
                raise Stop("Gradio inference failed. Check the private Space logs.")
            event, data = "", []
    if event == "complete":
        return unpack(data)
    raise Stop("Inference did not return a complete server event. No automatic resubmission.")


def unpack(data):
    payload = json.loads("\n".join(data))
    need(isinstance(payload, list) and len(payload) == 1 and isinstance(payload[0], str),
         "Expected exactly one Gradio text output")
    return json.loads(payload[0])


def check_result(result, data):
    need(isinstance(result, dict) and result.get("kit") == data["kit"], "Remote inference kit mismatch")
    tokens, lengths = result["tokens"], result["lengths"]
    need(isinstance(result["meta"], dict) and isinstance(tokens, list) and isinstance(lengths, list)
         and len(tokens) == len(lengths) == len(data["prompts"]), "Malformed remote batch")
    meta = result["meta"]
    need(meta.get("mode") == data["mode"] and meta.get("device") == ("cuda" if data["mode"] == "gpu" else "cpu")
         and meta.get("model") == "microsoft/rho-math-7b-v0.1"
         and meta.get("revision") == "2a5cde912e9d19b54399a86e5e788a7c13531299"
         and meta.get("weights_sha_verified") is True and meta.get("dtype") == "BF16"
         and meta.get("batch") == len(tokens), "Inference metadata differs from the released kit")
    need(all(isinstance(row, list) and 1 <= len(row) <= data["cap"] and all(
        type(i) is int and 0 <= i < 32000 for i in row) for row in tokens), "Malformed token IDs")
    need(all(type(n) is int and 1 <= n <= 32768 for n in lengths), "Malformed input lengths")
    return {k: result[k] for k in ("tokens", "lengths", "meta", "kit")}


def status(response):
    need(200 <= response.status_code < 300, f"Gradio HTTP status {int(response.status_code)}. No automatic retry.")


def infer(client, url, data):
    body = json.dumps(data, ensure_ascii=False, separators=(",", ":"))
    reply = client.post(url, json={"data": [body]})
    status(reply)
    event_id = reply.json().get("event_id")
    need(isinstance(event_id, str) and re.fullmatch(r"[A-Za-z0-9_-]{1,128}", event_id),
         "Missing or malformed Gradio event ID")
    with client.stream("GET", url + "/" + event_id, headers={"Accept": "text/event-stream"}) as response:
        status(response)
        return check_result(event_result(response.iter_lines()), data)


def execute(api, client, state_path, data):
    folder = state_path.parent
    journal = folder / "zero-reservations.json"
    with exclusive(folder / "transport.lock"):
        state = read_json(state_path)
        validate(state, data, folder)
        url = verify_space(api, state, data["mode"])
        doc = reserve(api, journal, state) if data["mode"] == "gpu" else None
        result = infer(client, url, data)
        if doc:
            settle(api, journal, doc)
        return result


def main():
    os.environ.update(HF_HUB_DISABLE_TELEMETRY="1", HF_HUB_VERBOSITY="error", HF_DEBUG="0")
    logging.disable(logging.CRITICAL)
    import huggingface_hub as hub
    try:
        import httpx
    except ImportError:
        import httpx2 as httpx
    need(hub.__version__ == "2.8.0", "Install huggingface_hub 2.8.0 in the separate client environment")
    persistent='--batch' in sys.argv
    timeout = httpx.Timeout(connect=35, write=60, pool=25, read=1200)
    with httpx.Client(follow_redirects=False,timeout=timeout) as client:
        for line in (sys.stdin.buffer if persistent else [sys.stdin.buffer.read()]):
            token=hub.get_token()
            need(token, "Hugging Face sign-in required")
            api=hub.HfApi(endpoint="https://huggingface.co", token=token)
            client.headers['Authorization']='Bearer '+token
            result=execute(api,client,Path(sys.argv[1]).resolve(),json.loads(line))
            sys.stdout.buffer.write(json.dumps(result,ensure_ascii=True,allow_nan=False).encode()+b"\n")
            sys.stdout.buffer.flush()


if __name__ == "__main__":
    try:
        main()
    except Stop as error:
        sys.exit(str(error))
    except Exception as error:
        # Errors from HTTP libraries can contain host details or request data.
        code = getattr(getattr(error, "response", None), "status_code", None)
        tail = f" HTTP status {code}" if type(code) is int else ""
        sys.exit(f"Transport stopped safely ({type(error).__name__}{tail}). Verify sign-in, Space and quota access.")

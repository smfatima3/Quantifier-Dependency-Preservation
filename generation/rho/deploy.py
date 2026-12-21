"""Create a private Gradio Space on CPU Basic and switch only to ZeroGPU after CPU validation.

Use Python 3.11+ with huggingface_hub 2.8.0 and a local Hugging Face login.
Keep the same --dir for cpu, gpu and status. No inference occurs in this script.
"""
from __future__ import annotations

import argparse
import contextlib
import hashlib
import json
import os
from pathlib import Path
import re
import sys
import tempfile
import time
import uuid

CPU = "cpu-basic"
ZERO = "zero-a10g"
MODEL = "microsoft/rho-math-7b-v0.1"
REV = "2a5cde912e9d19b54399a86e5e788a7c13531299"
SOURCE = ("README.md", "app.py", "requirements.txt", "stop_rules.py")
FILES = SOURCE + ("frozen.json",)


def require(condition, error):
    if not condition:
        raise RuntimeError(error)


def kit_hash(files):
    return hashlib.sha256(b"".join(
        name.encode() + b"\0" + hashlib.sha256(files[name]).digest()
        for name in sorted(SOURCE)
    )).hexdigest()


def load_files(folder):
    files = {}
    for name in FILES:
        path = folder / name
        require(not path.is_symlink() and path.resolve().parent == folder.resolve(),
                f"Unexpected path for {name}")
        files[name] = path.read_bytes()
    manifest = json.loads(files["frozen.json"])
    require(manifest.get("repo") == MODEL and manifest.get("revision") == REV,
            "The frozen model or revision differs from Rho-Math 7B v0.1.")
    require(manifest.get("kit") == kit_hash(files), "The four source files differ from frozen.json.")
    return files, manifest["kit"]


def save(path, data):
    new = path.with_suffix(".tmp")
    new.write_text(json.dumps(data, indent=2) + "\n", encoding="utf-8")
    new.replace(path)


@contextlib.contextmanager
def exclusive(folder):
    folder.mkdir(exist_ok=True, parents=True)
    with (folder / "deploy.lock").open("a+b") as lock:
        if not lock.tell():
            lock.write(b".")
            lock.flush()
        lock.seek(0)
        if os.name == "nt":
            import msvcrt
            msvcrt.locking(lock.fileno(), msvcrt.LK_NBLCK, 1)
        else:
            import fcntl
            fcntl.flock(lock, fcntl.LOCK_EX | fcntl.LOCK_NB)
        yield


def check_info(api, state):
    info = api.space_info(repo_id=state["repo"])
    require(info.id == state["repo"] and info.private is True, "Space identity or privacy changed.")
    require(not info.author or info.author == state["owner"], "Unexpected Space owner.")
    require(info.sdk in (None, "gradio") and not info.disabled, "Expected an enabled Gradio Space.")
    require(info.sha, "Space metadata did not include a commit SHA.")
    if state.get("commit"):
        require(info.sha == state["commit"], "Remote HEAD changed. No hardware change is permitted.")
    return info


def verify_remote(api, info, files):
    paths = set(api.list_repo_files(repo_id=info.id, repo_type="space", revision=info.sha))
    require(set(FILES).issubset(paths) and paths.issubset(set(FILES) | {".gitattributes"}),
            "Remote Space files differ from the five-file manifest.")
    with tempfile.TemporaryDirectory() as cache:
        for name in FILES:
            path = api.hf_hub_download(repo_id=info.id, repo_type="space", revision=info.sha,
                                       filename=name, cache_dir=cache)
            require(Path(path).read_bytes() == files[name], f"Unexpected deployed bytes for {name}.")


def runtime(api, state):
    rt = api.get_space_runtime(repo_id=state["repo"])
    val = lambda x: getattr(x, "value", x)
    stage, current, target = map(val, (rt.stage, rt.hardware, rt.requested_hardware))
    require(all(x in (None, CPU, ZERO) for x in (current, target)),
            "Unexpected hardware. This launcher supports only free CPU Basic and ZeroGPU.")
    return stage, current, target


def quota(api, user, minimum):
    pro = user.get("isPro", user.get("isProUser"))
    if pro is None:
        pro = api.get_user_overview(username=user["name"]).is_pro
    require(pro is True, "Cannot verify a personal PRO subscription. ZeroGPU switch blocked.")
    try:
        q = api.get_zero_gpu_quota()
    except Exception as exc:
        raise RuntimeError("Cannot check ZeroGPU quota. A fine-grained token requires read access "
                           "to billing usage. No hardware requested.") from exc
    print("Included GPU seconds remaining", q.remaining, "of", q.base, "reset", q.resets_at, flush=True)
    require(q.base >= 2400 and q.remaining >= max(150, minimum) and q.overquota_used in (None, 0),
            "Insufficient verified included GPU seconds. Wait for the next quota reset.")


def monitor(api, state, args):
    deadline = time.monotonic() + args.timeout
    previous = None
    expected = ZERO if state.get("zero_requested") else CPU
    while True:
        stage, current, target = runtime(api, state)
        if (stage, current, target) != previous:
            print("Stage", stage, "current", current, "requested", target, flush=True)
            previous = stage, current, target
        if not args.wait:
            return
        if stage == "RUNNING" and current == expected and target in (None, expected):
            check_info(api, state)
            print("Ready", expected, flush=True)
            return
        if stage in ("BUILD_ERROR", "CONFIG_ERROR", "RUNTIME_ERROR", "DELETING", "STOPPED", "PAUSED"):
            raise RuntimeError(f"Space stage {stage}. Inspect build and runtime logs under the private Space.")
        require(time.monotonic() < deadline,
                "Readiness deadline reached. Check logs and resume with status --wait using the same --dir.")
        time.sleep(15)


def deploy(args, api, hub):
    path = args.dir / "state.json"
    files, kit = load_files(args.space)
    user = api.whoami()
    owner = user["name"]
    if path.exists():
        state = json.loads(path.read_bytes())
    else:
        require(args.action == "cpu", "No deployment yet. Start with cpu and the same --dir.")
        state = dict(owner=owner, repo=owner + "/qm-rho-" + uuid.uuid4().hex[:16], kit=kit, commit=None)
        save(path, state)
    repo = state["repo"]
    require(state["owner"] == owner and repo.split("/")[0] == owner, "This Space belongs to another account.")
    require(kit == state["kit"], "The local kit changed. Restore the exact deployment files.")
    print("Private Space", "https://huggingface.co/spaces/" + repo, flush=True)
    if not state.get("initial"):
        require(args.action == "cpu", "Run cpu again to finish initial Space creation.")
        if not state.get("creating"):
            state["creating"] = True
            save(path, state)
            api.create_repo(repo_id=repo, repo_type="space", private=True, space_sdk="gradio",
                            space_hardware=CPU, exist_ok=False)
        else:
            try:
                check_info(api, state)
            except hub.errors.RepositoryNotFoundError:
                api.create_repo(repo_id=repo, repo_type="space", private=True, space_sdk="gradio",
                                space_hardware=CPU, exist_ok=False)
        state["initial"] = check_info(api, state).sha
        save(path, state)
    info = check_info(api, state)
    stage, current, target = runtime(api, state)
    if not state.get("commit"):
        require(args.action == "cpu" and ZERO not in (current, target), "Finish private CPU deployment first.")
        if info.sha == state["initial"]:
            operations = [hub.CommitOperationAdd(path_in_repo=name, path_or_fileobj=files[name]) for name in FILES]
            change = api.create_commit(repo_id=repo, repo_type="space", operations=operations,
                                       commit_message="Freeze Rho-Math CPU and ZeroGPU inference", parent_commit=info.sha)
            state["commit"] = change.oid
            save(path, state)
            info = check_info(api, state)
        else:
            verify_remote(api, info, files)
            state["commit"] = info.sha
            save(path, state)
    print("Frozen commit", state["commit"], "kit", kit, flush=True)
    if args.action != "status":
        verify_remote(api, info, files)
    if args.action == "cpu":
        require(not state.get("zero_requested") and ZERO not in (current, target),
                "ZeroGPU was already requested. Use status with this --dir.")
    if args.action == "gpu":
        raw = (args.dir / "cpu.json").read_bytes()
        result = json.loads(raw)
        require(result.get("passed") is True and result.get("kit_sha256") == kit,
                "A passing CPU report for this exact kit is required.")
        digest = hashlib.sha256(raw).hexdigest()
        require(state.get("cpu_sha256", digest) == digest, "The recorded CPU report changed.")
        quota(api, user, args.minimum_seconds)
        check_info(api, state)
        stage, current, target = runtime(api, state)
        if not state.get("zero_requested"):
            require(stage == "RUNNING" and current == CPU and target in (None, CPU),
                    "Wait for the CPU Basic Space to be ready before requesting ZeroGPU.")
            state.update(cpu_sha256=digest, zero_requested=True)
            save(path, state)
            api.request_space_hardware(repo_id=repo, hardware=ZERO)
        elif ZERO not in (current, target):
            raise RuntimeError("ZeroGPU switch was previously attempted. Inspect status and Space logs before retrying.")
    monitor(api, state, args)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("action", choices=("cpu", "gpu", "status"))
    parser.add_argument("--space", type=Path, required=True)
    parser.add_argument("--dir", type=Path, required=True)
    parser.add_argument("--wait", action="store_true")
    parser.add_argument("--timeout", type=int, default=3600)
    parser.add_argument("--minimum-seconds", type=int, default=150)
    args = parser.parse_args()
    import huggingface_hub as hub
    import huggingface_hub.errors
    require(hub.__version__ == "2.8.0", "Use huggingface_hub==2.8.0 in the launcher environment.")
    with exclusive(args.dir):
        deploy(args, hub.HfApi(endpoint="https://huggingface.co", token=True), hub)


if __name__ == "__main__":
    try:
        main()
    except KeyboardInterrupt:
        sys.exit("Interrupted. Reuse the same --dir to inspect the Space.")
    except Exception as error:
        sys.exit(re.sub(r"hf_[a-zA-Z0-9]{15,}", "[redacted]", f"{type(error).__name__}: {error}"))

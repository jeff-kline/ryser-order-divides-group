"""Replay every check listed in code/checks.tsv and compare with evidence/.

Run from the repository root:  python -I code/verify.py [path/to/ds.json]   (default data/ds.json)
The ds.json path is passed to every script as its first argument.  A check with a fourth
column also writes that per-m table to a temporary file, which is compared byte for byte
with the pinned copy in evidence/.  Prints one MATCH or DIFF line per check and exits
nonzero on any DIFF.
"""
import pathlib
import subprocess
import sys
import tempfile

ROOT = pathlib.Path(__file__).resolve().parent.parent
ds = sys.argv[1] if len(sys.argv) > 1 else str(ROOT / "data" / "ds.json")
bad = 0
for line in (ROOT / "code" / "checks.tsv").read_text().splitlines():
    if not line.strip() or line.startswith("#"):
        continue
    script, args, log, extra, _ = line.split("\t")
    with tempfile.TemporaryDirectory() as tmp:
        cmd = [sys.executable, "-I", str(ROOT / "code" / script), ds, *args.split()]
        if extra:
            cmd += ["--tsv", str(pathlib.Path(tmp) / extra)]
        out = subprocess.run(cmd, cwd=ROOT, capture_output=True, text=True, check=True).stdout
        ok = out == (ROOT / "evidence" / log).read_text()
        print(f"{'MATCH' if ok else 'DIFF '} {script} {args}".rstrip())
        if extra:
            ok2 = (pathlib.Path(tmp) / extra).read_bytes() == (ROOT / "evidence" / extra).read_bytes()
            print(f"{'MATCH' if ok2 else 'DIFF '} {extra} (byte comparison)")
            ok = ok and ok2
        bad += not ok
print("ALL MATCH" if bad == 0 else f"{bad} DIFF")
sys.exit(1 if bad else 0)

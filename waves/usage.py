"""Token use and cost of one tester run, from its decrypted reports.

    python waves/usage.py runs/<run id>

Reads each tester's agent-output.json (written by Claude Code), prints the
tokens and the cost per tester, and adds one line per tester to
~/.mobile-agent-testers/waves-usage.csv, the running ledger (kept on this PC,
never committed). Run it again for the same run and the old lines are replaced.
"""
import csv, json, sys
from pathlib import Path

run_dir = Path(sys.argv[1])
run_id = run_dir.name
ledger = Path.home() / ".mobile-agent-testers" / "waves-usage.csv"
FIELDS = ["run", "tester", "input", "output", "cache_write", "cache_read", "turns", "cost_usd"]

rows = []
for out in sorted(run_dir.glob("*/results/agent-output.json")):
    tester = out.parts[-3]
    try:
        d = json.loads(out.read_text(encoding="utf-8"))
    except ValueError:
        continue
    d = d[-1] if isinstance(d, list) else d
    u = d.get("usage") or {}
    rows.append({
        "run": run_id, "tester": tester,
        "input": u.get("input_tokens", 0), "output": u.get("output_tokens", 0),
        "cache_write": u.get("cache_creation_input_tokens", 0),
        "cache_read": u.get("cache_read_input_tokens", 0),
        "turns": d.get("num_turns", 0), "cost_usd": round(d.get("total_cost_usd", 0.0), 4),
    })

if not rows:
    sys.exit(f"No agent-output.json under {run_dir}")

old = []
if ledger.exists():
    with ledger.open(newline="") as f:
        old = [r for r in csv.DictReader(f) if r["run"] != run_id]
with ledger.open("w", newline="") as f:
    w = csv.DictWriter(f, FIELDS); w.writeheader(); w.writerows(old + rows)

def n(x): return f"{int(x):,}"
print(f"Run {run_id}")
for r in rows:
    total = int(r["input"]) + int(r["output"]) + int(r["cache_write"]) + int(r["cache_read"])
    print(f"  {r['tester']:<10} {n(total):>12} tokens  (out {n(r['output'])})  {r['turns']} turns  ${r['cost_usd']:.2f}")
run_cost = sum(r["cost_usd"] for r in rows)
all_cost = sum(float(r["cost_usd"]) for r in old) + run_cost
print(f"  this run: ${run_cost:.2f}    all runs so far: ${all_cost:.2f}  (ledger: {ledger})")

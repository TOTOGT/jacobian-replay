#!/usr/bin/env python3
"""Declaration-specific axiom gate. Reads the text output of `lake env lean Check.lean`.
PASS only if every required declaration reports axioms drawn from the whitelist, no `sorryAx`,
no error lines, and no declaration is missing. Usage: axiom_gate.py <output.txt>"""
import re,sys
WL={"propext","Classical.choice","Quot.sound"}
REQ=["jacobian_det_eq_neg_two","points_collide","points_pairwise_distinct","not_injective_despite_constant_jacobian"]
t=open(sys.argv[1],encoding="utf-8").read()
if len(sys.argv)>2: REQ=sys.argv[2:]
bad=[]
# Real diagnostics look like `File.lean:12:3: error: ...` or `error: ...` (lake). The bare word "error" inside
# a warning text must NOT trip the gate (false positive); a genuine error line must (false negative).
if re.search(r"(?m)^(?:\S+?:\d+:\d+: )?error\b",t): bad.append("compiler/lake error diagnostic present")
if re.search(r"(?i)declaration uses .?sorry|\bsorryAx\b",t): bad.append("sorry reported")
found={}
for m in re.finditer(r"'([^']+)' depends on axioms: \[([^\]]*)\]",t):
    found[m.group(1)]={a.strip() for a in m.group(2).split(",") if a.strip()}
for m in re.finditer(r"'([^']+)' does not depend on any axioms",t): found[m.group(1)]=set()
for d in REQ:
    if len(re.findall(r"'"+re.escape(d)+r"' (?:depends on axioms|does not depend)",t))>1: bad.append(f"duplicate report for {d}")
    if d not in found: bad.append(f"missing axiom report for {d}")
    elif found[d]-WL: bad.append(f"{d}: non-whitelisted axioms {sorted(found[d]-WL)}")
for d in REQ:
    if d in found: print(f"{d}: {sorted(found[d])}")
if bad:
    print("GATE FAIL:"); [print(" -",b) for b in bad]; sys.exit(1)
print("GATE PASS (this is a statement about THIS run's output only)")

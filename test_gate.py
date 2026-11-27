import subprocess,sys,glob,os
d=os.path.join(os.path.dirname(os.path.abspath(__file__)),"gate-fixtures"); ok=True
for f in sorted(glob.glob(d+"/*.txt")):
    exp=0 if os.path.basename(f).startswith("good") else 1
    r=subprocess.run([sys.executable,os.path.join(os.path.dirname(d),"axiom_gate.py"),f],capture_output=True,text=True)
    s="OK" if r.returncode==exp else "WRONG"; ok&=(s=="OK"); print(f"{os.path.basename(f):28} exit={r.returncode} expected={exp} {s}")
sys.exit(0 if ok else 1)

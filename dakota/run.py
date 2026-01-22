#!/usr/bin/env python3
import math
import subprocess
import sys
from pathlib import Path

PARAMS_FILE = sys.argv[1]
RESULTS_FILE = sys.argv[2]

# Always return something
Path(RESULTS_FILE).write_text("nan\n")

# -----------------------------
# Parse Dakota params
# -----------------------------
vals = {}
with open(PARAMS_FILE) as f:
    for line in f:
        parts = line.split()
        if len(parts) == 2:
            vals[parts[1]] = float(parts[0])

Rin = vals["Rin"]
AR = vals["AR"]
Lratio = vals["Lratio"]

# -----------------------------
# Low-fidelity model
# -----------------------------
def cp_lf(Rin, AR, Lratio, theta_deg=2.5):
    A1 = math.pi * Rin**2
    A2 = math.pi * (math.sqrt(AR)*Rin)**2
    cp_ideal = 1 - (A1/A2)**2
    L = 2*Rin*Lratio
    D = 2*Rin
    eta = math.exp(-0.08*math.radians(theta_deg)**2 - 1.5*(D/L))
    return eta*cp_ideal

cp_lf_val = cp_lf(Rin, AR, Lratio)

# -----------------------------
# Gatekeeper
# -----------------------------
RUN_HF = cp_lf_val > 0.2   # simple, robust, physics-based

if RUN_HF:
    subprocess.run(
        ["../dakota/runHF.sh", str(Rin), str(AR), str(Lratio), RESULTS_FILE],
        cwd="../diffuserHF",
        check=True
    )
else:
    Path(RESULTS_FILE).write_text(str(-cp_lf_val))

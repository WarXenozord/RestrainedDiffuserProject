#!/bin/bash
set -e

Rin=$1
AR=$2
Lratio=$3
RESULTS_FILE=$4

# -----------------------------
# Geometry math
# -----------------------------
thetaDeg=2.5
pi=3.141592653589793

Rout=$(bc -l <<< "sqrt($AR)*$Rin")
L=$(bc -l <<< "$Lratio*2*$Rin")
theta=$(bc -l <<< "$thetaDeg*$pi/180")

zin=$(bc -l <<< "$Rin * s($theta)")
zinNeg=$(bc -l <<< "-$zin")
zout=$(bc -l <<< "$Rout * s($theta)")
zoutNeg=$(bc -l <<< "-$zout")

# -----------------------------
# Generate mesh
# -----------------------------
sed \
 -e "s/@Rin@/$Rin/g" \
 -e "s/@Rout@/$Rout/g" \
 -e "s/@L@/$L/g" \
 -e "s/@zin@/$zin/g" \
 -e "s/@zinNeg@/$zinNeg/g" \
 -e "s/@zout@/$zout/g" \
 -e "s/@zoutNeg@/$zoutNeg/g" \
 ../dakota/blockMeshDict.in > system/blockMeshDict

rm -rf constant/polyMesh postProcessing
blockMesh > log.blockMesh
simpleFoam > log.simpleFoam

# -----------------------------
# Extract CP
# -----------------------------
PIN=$(awk '/^[^#]/ {sum+=$4; n++} END{print sum/n}' postProcessing/inletP0/10/*.xy)
POUT=$(awk '/^[^#]/ {sum+=$4; n++} END{print sum/n}' postProcessing/outletP0/10/*.xy)
UIN=$(awk '/^[^#]/ {sum+=sqrt($5^2+$6^2+$7^2); n++} END{print sum/n}' postProcessing/inletP0/10/*.xy)

CP=$(awk -v pin="$PIN" -v pout="$POUT" -v u="$UIN" \
     'BEGIN{print -(pout-pin)/(0.5*u*u)}')

echo "$CP" > "../dakota/$RESULTS_FILE"
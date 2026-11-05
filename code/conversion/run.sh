#!/usr/bin/env bash
# Re-run the BIDS conversion of dryad_10_5061_dryad_rv15dv4j4 from sourcedata/dryad_10.5061_dryad.rv15dv4j4/ (converter commit 8b032ad8cb).
# usage: bash code/conversion/run.sh <deposit root (this dataset)> <new output dir> [work dir]
# Needs python 3.12 with code/conversion/requirements.txt. The converter reads the census record of the release
# (code/conversion/inputs/); reproduce.py points it at sourcedata/dryad_10.5061_dryad.rv15dv4j4/ instead of the campaign path
# (/voyager/ceph/groups/sdp190/bpinto/fnirs500-20261103/data/dryad/10.5061_dryad.rv15dv4j4). Archives are staged (extracted) into the work dir. Output is a new BIDS tree; compare with this one.
set -euo pipefail
ROOT=$(cd "$1" && pwd); OUT=$2; WORK=${3:-$(mktemp -d)}
HERE=$ROOT/code/conversion
cd "$HERE/scripts"
python "$HERE/reproduce.py" --id dryad_10_5061_dryad_rv15dv4j4 --source "$ROOT/sourcedata/dryad_10.5061_dryad.rv15dv4j4" --inputs "$HERE/inputs" \
  --out "$OUT" --work "$WORK" --config "fnirs_bids/configs/dryad_10_5061_dryad_rv15dv4j4.json" --commit 8b032ad8cb

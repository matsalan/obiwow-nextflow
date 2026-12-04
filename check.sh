#!/usr/bin/env bash
# Runs levelN/main.nf on the test data and checks the result.
#   ./check.sh 1
set -euo pipefail
cd "$(dirname "$0")"

level="${1:-1}"
reads=data/prove.fastq.gz
[[ "$level" == 4 ]] && reads=data/langlesing/prove.fastq.gz
[[ -f "$reads" ]] || python3 ../data/lag_testdata.py data --uten-verktoy >/dev/null
mkdir -p data/annotering  # git keeps no empty folders

rm -rf "level${level}/results"
NXF_OFFLINE=true nextflow -log "level${level}/.nextflow.log" run "level${level}/main.nf" -stub \
  -profile lokal -work-dir "level${level}/work" -output-dir "level${level}/results" \
  --reads "$reads" --ref data/referanse --targets data/panel.bed --annot data/annotering \
  --exercise "$PWD/exercise/exercise.sh" --level "$level"
echo
python3 check_result.py "level${level}/results" "$level"

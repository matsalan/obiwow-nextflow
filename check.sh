#!/usr/bin/env bash
# Runs levelN/main.nf on the test data and checks the result.
#   ./check.sh 1             your code in level1/main.nf
#   ./check.sh 1 solution    the solution in solutions/level1/main.nf
set -euo pipefail
cd "$(dirname "$0")"

level="${1:-1}"
dir="level${level}"
[[ "${2:-}" == solution ]] && dir="solutions/level${level}"
reads=data/sample.fastq.gz
[[ "$level" == 4 ]] && reads=data/long_reads/sample.fastq.gz
[[ -f "$reads" ]] || python3 ../data/lag_testdata.py data --uten-verktoy >/dev/null
mkdir -p data/annotation  # git keeps no empty folders

rm -rf "${dir}/results"
NXF_OFFLINE=true nextflow -log "${dir}/.nextflow.log" run "${dir}/main.nf" -stub \
  -profile local -work-dir "${dir}/work" -output-dir "${dir}/results" \
  --reads "$reads" --ref data/reference --targets data/panel.bed --annot data/annotation \
  --exercise "$PWD/exercise/exercise.sh" --level "$level"
echo
python3 check_result.py "${dir}/results" "$level"

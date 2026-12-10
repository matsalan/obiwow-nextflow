#!/usr/bin/env bash
# The exercise version of the tools, for the Codespace (nextflow run -stub).
#
# Every module in modules/ has a stub block that calls this script instead of
# the real tool. The script checks that the inputs are of the type the process
# needs, and then gives the ready-made answer from a real run (answers/). So
# the Codespace only needs Nextflow and Java, and a wrong order gives a clear
# message.
#
#   exercise.sh LEVEL PROCESS EXPECTED[,EXPECTED] FILE [INDEX]
set -euo pipefail

level="$1" process="$2" wanted="$3" file="$4" index="${5:-}"
answers="$(cd "$(dirname "$0")" && pwd)/answers/level${level}/${process}"

# The data type of a file, from the name the modules give it.
type_of() {
  case "$(basename "$1")" in
    *.fastq.gz) echo fastq ;;
    *.sam) echo sam ;;
    *.bam) if [[ "$2" == *.bai ]]; then echo bam_indexed; elif [[ "$1" == *marked.bam ]]; then echo bam_marked; else echo bam_sorted; fi ;;
    variants.vcf.gz | small_variants.vcf.gz) echo vcf ;;
    normalised.vcf.gz) echo vcf_norm ;;
    phased.vcf.gz) echo vcf_phased ;;
    annotated.vcf.gz) echo vcf_annotated ;;
    ranked.vcf.gz) echo vcf_ranked ;;
    structural_variants.vcf.gz) echo vcf_sv ;;
    methylation.bed) echo methylation ;;
    genome.fa) echo genome ;;
    *.summary.txt) echo coverage ;;
    *) echo unknown ;;
  esac
}

# The names of the types, as on the backs of the cards.
name_of() {
  case "$1" in
    fastq) echo "FASTQ (reads)" ;;
    sam) echo "SAM (unsorted)" ;;
    bam_sorted) echo "BAM (sorted)" ;;
    bam_marked) echo "BAM (duplicates marked)" ;;
    bam_indexed) echo "BAM - index" ;;
    vcf) echo "VCF (variants)" ;;
    vcf_norm) echo "VCF (normalised)" ;;
    vcf_phased) echo "VCF (phased)" ;;
    vcf_annotated) echo "VCF (annotated)" ;;
    vcf_ranked) echo "VCF (ranked)" ;;
    vcf_sv) echo "VCF (structural variants)" ;;
    methylation) echo "Methylation (bedMethyl)" ;;
    genome) echo "Genome (assembled)" ;;
    coverage) echo "Coverage report" ;;
    *) echo "an unknown file" ;;
  esac
}

got="$(type_of "$file" "$index")"
if [[ ",${wanted}," != *",${got},"* ]]; then
  need=""
  IFS=, read -ra wanted_types <<< "$wanted"
  for t in "${wanted_types[@]}"; do need+="${need:+ or }$(name_of "$t")"; done
  echo "${process} needs ${need}, but got $(name_of "$got"): $(basename "$file")." >&2
  exit 1
fi

if [[ ! -d "$answers" ]]; then
  echo "${process} is not part of level ${level}." >&2
  exit 1
fi

# Copy the ready-made answers into the work folder. Files already there (the inputs) are left alone.
for answer in "$answers"/*; do
  [[ -e "$(basename "$answer")" ]] || cp "$answer" .
done
echo "Exercise: ${process} gave the ready-made answer. The real command is in real_command.sh."

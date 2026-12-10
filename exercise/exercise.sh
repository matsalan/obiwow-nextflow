#!/usr/bin/env bash
# Øvelsesversjonen av verktøyene, for Codespace-et (nextflow run -stub).
#
# Hver modul i nextflow/modules/ har en stub-blokk som kaller dette skriptet i
# stedet for det ekte verktøyet. Skriptet sjekker at inndataene er av typen
# prosessen trenger, og gir så det ferdige svaret fra en ekte kjøring
# (answers/, laget med scripts/lag_svar.py). Da trengs bare
# Nextflow og Java i Codespace-et, og feil rekkefølge gir en tydelig melding.
#
#   exercise.sh LEVEL PROCESS EXPECTED[,EXPECTED] FILE [INDEX]
set -euo pipefail

level="$1" process="$2" wanted="$3" file="$4" index="${5:-}"
answers="$(cd "$(dirname "$0")" && pwd)/answers/level${level}/${process}"

# Datatypen til en fil, ut fra navnet modulene gir den.
type_of() {
  case "$(basename "$1")" in
    *.fastq.gz) echo fastq ;;
    *.sam) echo sam ;;
    *.bam) if [[ "$2" == *.bai ]]; then echo bam_indeksert; elif [[ "$1" == *merket.bam ]]; then echo bam_merket; else echo bam_sortert; fi ;;
    varianter.vcf.gz | smaa_varianter.vcf.gz) echo vcf ;;
    normalisert.vcf.gz) echo vcf_norm ;;
    faset.vcf.gz) echo vcf_fase ;;
    annotert.vcf.gz) echo vcf_annotert ;;
    rangert.vcf.gz) echo vcf_rangert ;;
    strukturvarianter.vcf.gz) echo vcf_sv ;;
    metylering.bed) echo metylering ;;
    genom.fa) echo genom ;;
    *.summary.txt) echo dekning ;;
    *) echo ukjent ;;
  esac
}

# Navnene på typene, som på baksiden av kortene.
name_of() {
  case "$1" in
    fastq) echo "FASTQ (reads)" ;;
    sam) echo "SAM (unsorted)" ;;
    bam_sortert) echo "BAM (sorted)" ;;
    bam_merket) echo "BAM (duplicates marked)" ;;
    bam_indeksert) echo "BAM - index" ;;
    vcf) echo "VCF (variants)" ;;
    vcf_norm) echo "VCF (normalised)" ;;
    vcf_fase) echo "VCF (phased)" ;;
    vcf_annotert) echo "VCF (annotated)" ;;
    vcf_rangert) echo "VCF (ranked)" ;;
    vcf_sv) echo "VCF (structural variants)" ;;
    metylering) echo "Methylation (bedMethyl)" ;;
    genom) echo "Genome (assembled)" ;;
    dekning) echo "Coverage report" ;;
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

# Ferdige svar inn i arbeidsmappa. Filer som finnes fra før (inndata) røres ikke.
for answer in "$answers"/*; do
  [[ -e "$(basename "$answer")" ]] || cp "$answer" .
done
echo "Exercise: ${process} gave the ready-made answer. The real command is in real_command.sh."

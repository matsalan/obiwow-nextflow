vep_bin=$(command -v vep)
"$(dirname "$vep_bin")/perl" "$vep_bin" \
    --input_file normalised.vcf.gz \
    --output_file annotated.vcf.gz \
    --format vcf \
    --vcf \
    --compress_output bgzip \
    --no_stats \
    --symbol \
    --fasta reference/reference.fa \
    --gff annotation/genes.gff.gz \
    --custom file=annotation/clinvar.vcf.gz,short_name=ClinVar,format=vcf,type=exact,fields=CLNSIG

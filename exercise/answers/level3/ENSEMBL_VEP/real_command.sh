vep_bin=$(command -v vep)
"$(dirname "$vep_bin")/perl" "$vep_bin" \
    --input_file normalisert.vcf.gz \
    --output_file annotert.vcf.gz \
    --format vcf \
    --vcf \
    --compress_output bgzip \
    --no_stats \
    --symbol \
    --fasta referanse/referanse.fa \
    --gff annotering/gener.gff.gz \
    --custom file=annotering/clinvar.vcf.gz,short_name=ClinVar,format=vcf,type=exact,fields=CLNSIG

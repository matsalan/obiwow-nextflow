bcftools norm \
    --fasta-ref referanse/referanse.fa \
    --multiallelics -any \
    --output-type z \
    --output normalisert.vcf.gz \
    varianter.vcf.gz

bcftools norm \
    --fasta-ref reference/reference.fa \
    --multiallelics -any \
    --output-type z \
    --output normalised.vcf.gz \
    variants.vcf.gz

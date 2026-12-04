gatk HaplotypeCaller \
    --reference referanse/referanse.fa \
    --input merket.bam \
    --intervals panel.bed \
    --output varianter.vcf.gz

gatk HaplotypeCaller \
    --reference referanse/referanse.fa \
    --input sortert.bam \
    --intervals panel.bed \
    --output varianter.vcf.gz

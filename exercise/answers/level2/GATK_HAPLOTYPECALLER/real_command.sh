gatk HaplotypeCaller \
    --reference reference/reference.fa \
    --input sorted.bam \
    --intervals panel.bed \
    --output variants.vcf.gz

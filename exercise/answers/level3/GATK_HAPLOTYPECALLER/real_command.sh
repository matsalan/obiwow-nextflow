gatk HaplotypeCaller \
    --reference reference/reference.fa \
    --input marked.bam \
    --intervals panel.bed \
    --output variants.vcf.gz

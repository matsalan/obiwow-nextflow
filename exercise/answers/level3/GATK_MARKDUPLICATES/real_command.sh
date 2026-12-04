gatk MarkDuplicates \
    --INPUT sortert.bam \
    --OUTPUT merket.bam \
    --METRICS_FILE duplikater.txt

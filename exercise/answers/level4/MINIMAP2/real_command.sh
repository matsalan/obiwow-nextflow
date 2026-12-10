minimap2 \
    -y \
    -ax map-ont \
    -R '@RG\tID:sample\tSM:sample' \
    -t 2 \
    -o aligned.sam \
    reference/reference.fa \
    sample.fastq.gz

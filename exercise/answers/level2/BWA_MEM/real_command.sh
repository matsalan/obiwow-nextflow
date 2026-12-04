bwa mem \
    -R '@RG\tID:prove\tSM:prove' \
    -t 2 \
    -o justert.sam \
    referanse/referanse.fa \
    qc.fastq.gz

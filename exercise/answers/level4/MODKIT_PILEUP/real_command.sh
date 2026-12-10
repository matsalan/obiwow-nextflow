modkit pileup \
    sorted.bam \
    methylation.bed \
    --reference reference/reference.fa \
    --modified-bases 5mC \
    --cpg \
    --combine-strands \
    --threads 2

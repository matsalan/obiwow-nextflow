hifiasm --ont -f0 -t 2 -o genome sample.fastq.gz 2> hifiasm.log
awk '/^S/ { print ">hap1_" $2; print $3 }' genome.bp.hap1.p_ctg.gfa > genome.fa
awk '/^S/ { print ">hap2_" $2; print $3 }' genome.bp.hap2.p_ctg.gfa >> genome.fa

hifiasm --ont -f0 -t 2 -o genom prove.fastq.gz 2> hifiasm.log
awk '/^S/ { print ">hap1_" $2; print $3 }' genom.bp.hap1.p_ctg.gfa > genom.fa
awk '/^S/ { print ">hap2_" $2; print $3 }' genom.bp.hap2.p_ctg.gfa >> genom.fa

/**
 * ASM: Assembly (hifiasm). Puts the reads together into whole chromosomes, one from each parent, without a reference.
 * - **In:** `reads`: FASTQ (reads)
 * - **Out:** `.out.fasta`: Genome (assembled)
 */
process HIFIASM {
    tag "${reads.simpleName}"

    input:
    path reads

    output:
    path 'genome.fa', emit: fasta

    script:
    // --ont: reads from nanopore. -f0: no Bloom filter, as hifiasm recommends for small genomes.
    // One contig per chromosome (hap1 and hap2), rewritten from GFA to FASTA.
    """
    hifiasm --ont -f0 -t ${task.cpus} -o genome ${reads} 2> hifiasm.log
    awk '/^S/ { print ">hap1_" \$2; print \$3 }' genome.bp.hap1.p_ctg.gfa > genome.fa
    awk '/^S/ { print ">hap2_" \$2; print \$3 }' genome.bp.hap2.p_ctg.gfa >> genome.fa
    """

    stub:
    // The exercise in the Codespace (nextflow run -stub): checks that the inputs are the right
    // type, and gives the ready-made answer from a real run instead of running the tool.
    """
    bash ${params.exercise} ${params.level} ${task.process} fastq ${reads}
    """
}

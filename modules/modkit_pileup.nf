/**
 * METH: Methylation (modkit). Reads where the DNA has methyl groups, which switch genes on and off. Long reads carry them.
 * - **In:** `bam_bai`: BAM - index; `ref`: the reference
 * - **Out:** `.out.bed`: Methylation (bedMethyl)
 */
process MODKIT_PILEUP {
    tag "${bam.simpleName}"

    input:
    tuple path(bam), path(bai)
    path ref

    output:
    path 'metylering.bed', emit: bed

    script:
    // 5mC in CpG, with both DNA strands combined.
    """
    modkit pileup \\
        ${bam} \\
        metylering.bed \\
        --reference ${ref}/referanse.fa \\
        --modified-bases 5mC \\
        --cpg \\
        --combine-strands \\
        --threads ${task.cpus}
    """

    stub:
    // The exercise in the Codespace (nextflow run -stub): checks that the inputs are the right
    // type, and gives the ready-made answer from a real run instead of running the tool.
    """
    bash ${params.exercise} ${params.level} ${task.process} bam_indeksert ${bam} ${bai}
    """
}

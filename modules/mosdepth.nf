/**
 * DEPTH: Coverage (mosdepth). Counts how many reads cover each part of the genome.
 * - **In:** `bam_bai`: BAM - index
 * - **Out:** `.out.summary`: Coverage report
 */
process MOSDEPTH {
    tag "${bam.simpleName}"

    input:
    tuple path(bam), path(bai)

    output:
    path 'dekning.mosdepth.summary.txt', emit: summary

    script:
    """
    mosdepth --no-per-base --threads ${task.cpus} dekning ${bam}
    """

    stub:
    // The exercise in the Codespace (nextflow run -stub): checks that the inputs are the right
    // type, and gives the ready-made answer from a real run instead of running the tool.
    """
    bash ${params.exercise} ${params.level} ${task.process} bam_indeksert ${bam} ${bai}
    """
}

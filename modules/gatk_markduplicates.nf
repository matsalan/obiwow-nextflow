/**
 * MARKDUP: Mark duplicates (GATK MarkDuplicates). Marks reads that are copies of the same piece of DNA, so they are not counted twice.
 * - **In:** `bam`: BAM (sorted)
 * - **Out:** `.out.bam`: BAM (duplicates marked)
 */
process GATK_MARKDUPLICATES {
    tag "${bam.simpleName}"

    input:
    path bam

    output:
    path 'merket.bam', emit: bam

    script:
    """
    gatk MarkDuplicates \\
        --INPUT ${bam} \\
        --OUTPUT merket.bam \\
        --METRICS_FILE duplikater.txt
    """

    stub:
    // The exercise in the Codespace (nextflow run -stub): checks that the inputs are the right
    // type, and gives the ready-made answer from a real run instead of running the tool.
    """
    bash ${params.exercise} ${params.level} ${task.process} bam_sortert ${bam}
    """
}

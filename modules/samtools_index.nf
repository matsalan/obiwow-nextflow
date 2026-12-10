/**
 * INDEX: Indexing (samtools index). Makes an index, so tools can jump straight to a region.
 * - **In:** `bam`: BAM (sorted) or BAM (duplicates marked)
 * - **Out:** `.out.bam_bai`: BAM - index
 */
process SAMTOOLS_INDEX {
    tag "${bam.simpleName}"

    input:
    path bam

    output:
    tuple path(bam), path("${bam}.bai"), emit: bam_bai

    script:
    """
    samtools index ${bam}
    """

    stub:
    // The exercise in the Codespace (nextflow run -stub): checks that the inputs are the right
    // type, and gives the ready-made answer from a real run instead of running the tool.
    """
    bash ${params.exercise} ${params.level} ${task.process} bam_sortert,bam_merket ${bam}
    """
}

/**
 * SORT: Sorting (samtools sort). Sorts reads by their position in the genome.
 * - **In:** `aln`: SAM (unsorted)
 * - **Out:** `.out.bam`: BAM (sorted)
 */
process SAMTOOLS_SORT {
    tag "${aln.simpleName}"

    input:
    path aln

    output:
    path 'sortert.bam', emit: bam

    script:
    """
    samtools sort -@ ${task.cpus} -o sortert.bam ${aln}
    """

    stub:
    // The exercise in the Codespace (nextflow run -stub): checks that the inputs are the right
    // type, and gives the ready-made answer from a real run instead of running the tool.
    """
    bash ${params.exercise} ${params.level} ${task.process} sam ${aln}
    """
}

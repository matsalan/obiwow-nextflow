/**
 * MAP: Long-read alignment (minimap2). Finds where in the reference each long read belongs, even when it skips a piece.
 * - **In:** `reads`: FASTQ (reads); `ref`: the reference
 * - **Out:** `.out.sam`: SAM (unsorted)
 */
process MINIMAP2 {
    tag "${reads.simpleName}"

    input:
    path reads
    path ref

    output:
    path 'aligned.sam', emit: sam

    script:
    // map-ont: the settings for long nanopore reads. -y keeps the methylation tags
    // (MM/ML) from the FASTQ file. ref is the folder with reference.fa.
    """
    minimap2 \\
        -y \\
        -ax map-ont \\
        -R '@RG\\tID:sample\\tSM:sample' \\
        -t ${task.cpus} \\
        -o aligned.sam \\
        ${ref}/reference.fa \\
        ${reads}
    """

    stub:
    // The exercise in the Codespace (nextflow run -stub): checks that the inputs are the right
    // type, and gives the ready-made answer from a real run instead of running the tool.
    """
    bash ${params.exercise} ${params.level} ${task.process} fastq ${reads}
    """
}

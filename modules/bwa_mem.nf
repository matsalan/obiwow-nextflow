/**
 * ALIGN: Alignment to the reference (bwa mem). Finds where in the reference each read belongs.
 * - **In:** `reads`: FASTQ (reads); `ref`: the reference
 * - **Out:** `.out.sam`: SAM (unsorted)
 */
process BWA_MEM {
    tag "${reads.simpleName}"

    input:
    path reads
    path ref

    output:
    path 'aligned.sam', emit: sam

    script:
    // ref is the folder with reference.fa and the BWA index.
    """
    bwa mem \\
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

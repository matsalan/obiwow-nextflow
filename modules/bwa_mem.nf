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
    path 'justert.sam', emit: sam

    script:
    // ref is the folder with referanse.fa and the BWA index.
    """
    bwa mem \\
        -R '@RG\\tID:prove\\tSM:prove' \\
        -t ${task.cpus} \\
        -o justert.sam \\
        ${ref}/referanse.fa \\
        ${reads}
    """

    stub:
    // The exercise in the Codespace (nextflow run -stub): checks that the inputs are the right
    // type, and gives the ready-made answer from a real run instead of running the tool.
    """
    bash ${params.exercise} ${params.level} ${task.process} fastq ${reads}
    """
}

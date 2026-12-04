/**
 * QC: Quality control and trimming (fastp). Removes adapters and low-quality reads.
 * - **In:** `reads`: FASTQ (reads)
 * - **Out:** `.out.reads`: FASTQ (reads); `.out.html`: report
 */
process FASTP {
    tag "${reads.simpleName}"

    input:
    path reads

    output:
    path 'qc.fastq.gz', emit: reads
    path 'fastp.html', emit: html
    path 'fastp.json', emit: json

    script:
    """
    fastp \\
        --in1 ${reads} \\
        --out1 qc.fastq.gz \\
        --html fastp.html \\
        --json fastp.json \\
        --thread ${task.cpus}
    """

    stub:
    // The exercise in the Codespace (nextflow run -stub): checks that the inputs are the right
    // type, and gives the ready-made answer from a real run instead of running the tool.
    """
    bash ${params.exercise} ${params.level} ${task.process} fastq ${reads}
    """
}

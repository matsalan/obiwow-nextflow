/**
 * SV: Structural variants (Sniffles). Finds large changes: pieces of DNA that are missing, flipped or inserted.
 * - **In:** `bam_bai`: BAM - index
 * - **Out:** `.out.vcf`: VCF (structural variants)
 */
process SNIFFLES {
    tag "${bam.simpleName}"

    input:
    tuple path(bam), path(bai)

    output:
    path 'structural_variants.vcf.gz', emit: vcf

    script:
    // --all-contigs: the workshop chromosome is only 5000 bases, and Sniffles otherwise
    // skips chromosomes under 1 Mb.
    """
    sniffles \\
        --input ${bam} \\
        --vcf structural_variants.vcf.gz \\
        --all-contigs \\
        --threads ${task.cpus}
    """

    stub:
    // The exercise in the Codespace (nextflow run -stub): checks that the inputs are the right
    // type, and gives the ready-made answer from a real run instead of running the tool.
    """
    bash ${params.exercise} ${params.level} ${task.process} bam_indexed ${bam} ${bai}
    """
}

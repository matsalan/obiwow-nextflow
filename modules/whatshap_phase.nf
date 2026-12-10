/**
 * PHASE: Phasing (WhatsHap). Finds which variants sit on the same chromosome, by seeing which ones appear in the same long reads.
 * - **In:** `vcf`: VCF (variants); `bam_bai`: BAM - index from INDEX, earlier in the flow; `ref`: the reference
 * - **Out:** `.out.vcf`: VCF (phased)
 */
process WHATSHAP_PHASE {
    tag "${vcf.simpleName}"

    input:
    path vcf
    tuple path(bam), path(bai)
    path ref

    output:
    path 'phased.vcf.gz', emit: vcf

    script:
    """
    whatshap phase \\
        --reference ${ref}/reference.fa \\
        -o phased.vcf.gz \\
        ${vcf} \\
        ${bam}
    """

    stub:
    // The exercise in the Codespace (nextflow run -stub): checks that the inputs are the right
    // type, and gives the ready-made answer from a real run instead of running the tool.
    """
    bash ${params.exercise} ${params.level} ${task.process} vcf ${vcf}
    """
}

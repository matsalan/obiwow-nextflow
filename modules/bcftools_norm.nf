/**
 * NORM: Normalisation (bcftools norm). Writes each variant in one fixed form, so it can be looked up.
 * - **In:** `vcf`: VCF (variants); `ref`: the reference
 * - **Out:** `.out.vcf`: VCF (normalised)
 */
process BCFTOOLS_NORM {
    tag "${vcf.simpleName}"

    input:
    path vcf
    path ref

    output:
    path 'normalisert.vcf.gz', emit: vcf

    script:
    // Splits variants with several alternatives and left-aligns them against the reference.
    """
    bcftools norm \\
        --fasta-ref ${ref}/referanse.fa \\
        --multiallelics -any \\
        --output-type z \\
        --output normalisert.vcf.gz \\
        ${vcf}
    """

    stub:
    // The exercise in the Codespace (nextflow run -stub): checks that the inputs are the right
    // type, and gives the ready-made answer from a real run instead of running the tool.
    """
    bash ${params.exercise} ${params.level} ${task.process} vcf ${vcf}
    """
}

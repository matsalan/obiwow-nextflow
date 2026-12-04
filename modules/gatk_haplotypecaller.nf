/**
 * CALL: Variant calling (GATK HaplotypeCaller). Finds the positions in the gene panel where the sample differs from the reference.
 * - **In:** `bam_bai`: BAM + index; `ref`: the reference; `targets`: the gene panel
 * - **Out:** `.out.vcf`: VCF (variants)
 */
process GATK_HAPLOTYPECALLER {
    tag "${bam.simpleName}"

    input:
    tuple path(bam), path(bai)
    path ref
    path targets

    output:
    path 'varianter.vcf.gz', emit: vcf

    script:
    // ref is the folder with referanse.fa, .fai and .dict. --intervals looks up
    // the target regions directly, and so needs the index (.bai).
    """
    gatk HaplotypeCaller \\
        --reference ${ref}/referanse.fa \\
        --input ${bam} \\
        --intervals ${targets} \\
        --output varianter.vcf.gz
    """

    stub:
    // The exercise in the Codespace (nextflow run -stub): checks that the inputs are the right
    // type, and gives the ready-made answer from a real run instead of running the tool.
    """
    bash ${params.exercise} ${params.level} ${task.process} bam_indeksert ${bam} ${bai}
    """
}

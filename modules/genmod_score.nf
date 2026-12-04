/**
 * RANK: Ranking (Genmod). Scores each variant, so the most likely disease variants come out on top.
 * - **In:** `vcf`: VCF (annotated); `annot`: the annotation folder
 * - **Out:** `.out.vcf`: VCF (ranked)
 */
process GENMOD_SCORE {
    tag "${vcf.simpleName}"

    input:
    path vcf
    path annot

    output:
    path 'rangert.vcf.gz', emit: vcf

    script:
    // The ranking model is in annot, as in nf-core/raredisease: scores for what
    // ClinVar says, and for how much the variant changes the protein.
    """
    printf 'F1\\tprove\\t0\\t0\\t1\\t2\\n' > familie.ped
    genmod score --score_config ${annot}/rangering.ini --family_file familie.ped ${vcf} | bgzip > rangert.vcf.gz
    """

    stub:
    // The exercise in the Codespace (nextflow run -stub): checks that the inputs are the right
    // type, and gives the ready-made answer from a real run instead of running the tool.
    """
    bash ${params.exercise} ${params.level} ${task.process} vcf_annotert ${vcf}
    """
}

/**
 * SNV: Small variants (Clair3). A neural network finds single bases and small pieces that have changed.
 * - **In:** `bam_bai`: BAM - index; `ref`: the reference
 * - **Out:** `.out.vcf`: VCF (variants)
 */
process CLAIR3 {
    tag "${bam.simpleName}"

    input:
    tuple path(bam), path(bai)
    path ref

    output:
    path 'smaa_varianter.vcf.gz', emit: vcf

    script:
    // Clair3 calls python3 and its helper tools from PATH. Without Docker they live
    // in Clair3's own pixi environment, so that goes first. The model is for nanopore R10.
    """
    clair3_bin=\$(dirname "\$(command -v run_clair3.sh)")
    export PATH="\$clair3_bin:\$PATH"
    run_clair3.sh \\
        --bam_fn=${bam} \\
        --ref_fn=${ref}/referanse.fa \\
        --threads=${task.cpus} \\
        --platform=ont \\
        --model_path="\$clair3_bin/models/r1041_e82_400bps_sup_v520" \\
        --include_all_ctgs \\
        --sample_name=prove \\
        --output="\$PWD/clair3"
    cp clair3/merge_output.vcf.gz smaa_varianter.vcf.gz
    """

    stub:
    // The exercise in the Codespace (nextflow run -stub): checks that the inputs are the right
    // type, and gives the ready-made answer from a real run instead of running the tool.
    """
    bash ${params.exercise} ${params.level} ${task.process} bam_indeksert ${bam} ${bai}
    """
}

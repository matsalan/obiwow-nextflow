/**
 * VEP: Annotation (Ensembl VEP). Finds the gene each variant hits, what it does to the protein, and what ClinVar says.
 * - **In:** `vcf`: VCF (normalised) or VCF (phased); `ref`: the reference; `annot`: the annotation folder
 * - **Out:** `.out.vcf`: VCF (annotated)
 */
process ENSEMBL_VEP {
    tag "${vcf.simpleName}"

    input:
    path vcf
    path ref
    path annot

    output:
    path 'annotated.vcf.gz', emit: vcf

    script:
    // Without VEP's large database: only the workshop gene and the "ClinVar" file from annot.
    // vep is started with the Perl from its own environment, where VEP's libraries are.
    """
    vep_bin=\$(command -v vep)
    "\$(dirname "\$vep_bin")/perl" "\$vep_bin" \\
        --input_file ${vcf} \\
        --output_file annotated.vcf.gz \\
        --format vcf \\
        --vcf \\
        --compress_output bgzip \\
        --no_stats \\
        --symbol \\
        --fasta ${ref}/reference.fa \\
        --gff ${annot}/genes.gff.gz \\
        --custom file=${annot}/clinvar.vcf.gz,short_name=ClinVar,format=vcf,type=exact,fields=CLNSIG
    """

    stub:
    // The exercise in the Codespace (nextflow run -stub): checks that the inputs are the right
    // type, and gives the ready-made answer from a real run instead of running the tool.
    """
    bash ${params.exercise} ${params.level} ${task.process} vcf_norm,vcf_phased ${vcf}
    """
}

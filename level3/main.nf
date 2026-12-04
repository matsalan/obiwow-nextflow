include { FASTP }                from '../modules/fastp.nf'
include { BWA_MEM }              from '../modules/bwa_mem.nf'
include { SAMTOOLS_SORT }        from '../modules/samtools_sort.nf'
include { GATK_MARKDUPLICATES }  from '../modules/gatk_markduplicates.nf'
include { SAMTOOLS_INDEX }       from '../modules/samtools_index.nf'
include { GATK_HAPLOTYPECALLER } from '../modules/gatk_haplotypecaller.nf'
include { BCFTOOLS_NORM }        from '../modules/bcftools_norm.nf'
include { ENSEMBL_VEP }          from '../modules/ensembl_vep.nf'
include { GENMOD_SCORE }         from '../modules/genmod_score.nf'

workflow {
    main:
    reads = channel.fromPath(params.reads, checkIfExists: true)
    ref = file(params.ref, checkIfExists: true)
    targets = file(params.targets, checkIfExists: true)
    annot = file(params.annot, checkIfExists: true)

    // Write the connections here.

    publish:
    vcf = channel.empty()
}

output {
    vcf {
        path 'vcf'
    }
}

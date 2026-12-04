include { FASTP }                from '../modules/fastp.nf'
include { BWA_MEM }              from '../modules/bwa_mem.nf'
include { SAMTOOLS_SORT }        from '../modules/samtools_sort.nf'
include { SAMTOOLS_INDEX }       from '../modules/samtools_index.nf'
include { GATK_HAPLOTYPECALLER } from '../modules/gatk_haplotypecaller.nf'

workflow {
    main:
    reads = channel.fromPath(params.reads, checkIfExists: true)
    ref = file(params.ref, checkIfExists: true)
    targets = file(params.targets, checkIfExists: true)

    // Write the connections here.

    publish:
    vcf = channel.empty()
    rapporter = channel.empty()
}

output {
    vcf {
        path 'vcf'
    }
    rapporter {
        path 'rapporter'
    }
}

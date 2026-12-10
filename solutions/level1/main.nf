/*
 * Made by the card kiosk from the cards on the table.
 *
 * Main flow:     INN → ALIGN → SORT → INDEX → CALL → UT
 */

include { BWA_MEM } from '../../modules/bwa_mem.nf'
include { SAMTOOLS_SORT } from '../../modules/samtools_sort.nf'
include { SAMTOOLS_INDEX } from '../../modules/samtools_index.nf'
include { GATK_HAPLOTYPECALLER } from '../../modules/gatk_haplotypecaller.nf'

workflow {
    main:
    // INN: FASTQ
    reads = channel.fromPath(params.reads, checkIfExists: true)
    ref = file(params.ref, checkIfExists: true)
    targets = file(params.targets, checkIfExists: true)

    // ALIGN: Alignment to the reference (bwa mem)
    BWA_MEM(reads, ref)

    // SORT: Sorting (samtools sort)
    SAMTOOLS_SORT(BWA_MEM.out.sam)

    // INDEX: Indexing (samtools index)
    SAMTOOLS_INDEX(SAMTOOLS_SORT.out.bam)

    // CALL: Variant calling (GATK HaplotypeCaller)
    GATK_HAPLOTYPECALLER(SAMTOOLS_INDEX.out.bam_bai, ref, targets)

    publish:
    // UT: VCF
    vcf = GATK_HAPLOTYPECALLER.out.vcf
}

output {
    vcf {
        path 'vcf'
    }
}

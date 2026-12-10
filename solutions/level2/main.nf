/*
 * Made from the cards on the table.
 *
 * Main flow:     IN → QC → ALIGN → SORT → INDEX → CALL → OUT
 */

include { FASTP } from '../../modules/fastp.nf'
include { BWA_MEM } from '../../modules/bwa_mem.nf'
include { SAMTOOLS_SORT } from '../../modules/samtools_sort.nf'
include { SAMTOOLS_INDEX } from '../../modules/samtools_index.nf'
include { GATK_HAPLOTYPECALLER } from '../../modules/gatk_haplotypecaller.nf'

workflow {
    main:
    // IN: FASTQ
    reads = channel.fromPath(params.reads, checkIfExists: true)
    // REF: Reference genome
    ref = file(params.ref, checkIfExists: true)
    // PANEL: Gene panel
    targets = file(params.targets, checkIfExists: true)

    // QC: Quality control and trimming (fastp)
    FASTP(reads)

    // ALIGN: Alignment to the reference (bwa mem)
    BWA_MEM(FASTP.out.reads, ref)

    // SORT: Sorting (samtools sort)
    SAMTOOLS_SORT(BWA_MEM.out.sam)

    // INDEX: Indexing (samtools index)
    SAMTOOLS_INDEX(SAMTOOLS_SORT.out.bam)

    // CALL: Variant calling (GATK HaplotypeCaller)
    GATK_HAPLOTYPECALLER(SAMTOOLS_INDEX.out.bam_bai, ref, targets)

    publish:
    // OUT: VCF
    vcf = GATK_HAPLOTYPECALLER.out.vcf
    reports = FASTP.out.html
}

output {
    vcf {
        path 'vcf'
    }
    reports {
        path 'reports'
    }
}

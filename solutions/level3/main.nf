/*
 * Made by the card kiosk from the cards on the table.
 *
 * Main flow:     INN → QC → ALIGN → SORT → MARKDUP → INDEX → CALL → NORM → VEP → RANK → UT
 */

include { FASTP } from '../../modules/fastp.nf'
include { BWA_MEM } from '../../modules/bwa_mem.nf'
include { SAMTOOLS_SORT } from '../../modules/samtools_sort.nf'
include { GATK_MARKDUPLICATES } from '../../modules/gatk_markduplicates.nf'
include { SAMTOOLS_INDEX } from '../../modules/samtools_index.nf'
include { GATK_HAPLOTYPECALLER } from '../../modules/gatk_haplotypecaller.nf'
include { BCFTOOLS_NORM } from '../../modules/bcftools_norm.nf'
include { ENSEMBL_VEP } from '../../modules/ensembl_vep.nf'
include { GENMOD_SCORE } from '../../modules/genmod_score.nf'

workflow {
    main:
    // INN: FASTQ
    reads = channel.fromPath(params.reads, checkIfExists: true)
    // REF: Reference genome
    ref = file(params.ref, checkIfExists: true)
    // PANEL: Gene panel
    targets = file(params.targets, checkIfExists: true)
    // ANNOT: Gene model, ClinVar and ranking model
    annot = file(params.annot, checkIfExists: true)

    // QC: Quality control and trimming (fastp)
    FASTP(reads)

    // ALIGN: Alignment to the reference (bwa mem)
    BWA_MEM(FASTP.out.reads, ref)

    // SORT: Sorting (samtools sort)
    SAMTOOLS_SORT(BWA_MEM.out.sam)

    // MARKDUP: Mark duplicates (GATK MarkDuplicates)
    GATK_MARKDUPLICATES(SAMTOOLS_SORT.out.bam)

    // INDEX: Indexing (samtools index)
    SAMTOOLS_INDEX(GATK_MARKDUPLICATES.out.bam)

    // CALL: Variant calling (GATK HaplotypeCaller)
    GATK_HAPLOTYPECALLER(SAMTOOLS_INDEX.out.bam_bai, ref, targets)

    // NORM: Normalisation (bcftools norm)
    BCFTOOLS_NORM(GATK_HAPLOTYPECALLER.out.vcf, ref)

    // VEP: Annotation (Ensembl VEP)
    ENSEMBL_VEP(BCFTOOLS_NORM.out.vcf, ref, annot)

    // RANK: Ranking (Genmod)
    GENMOD_SCORE(ENSEMBL_VEP.out.vcf, annot)

    publish:
    // UT: VCF
    vcf = GENMOD_SCORE.out.vcf
    rapporter = FASTP.out.html
}

output {
    vcf {
        path 'vcf'
    }
    rapporter {
        path 'rapporter'
    }
}

/*
 * Made by the card kiosk from the cards on the table.
 *
 * Main flow:     INN → MAP → SORT → INDEX → SNV → PHASE → VEP → RANK → UT
 * Side branches: INN → ASM, INDEX → SV, INDEX → METH, INDEX → DEPTH
 */

include { MINIMAP2 } from '../../modules/minimap2.nf'
include { SAMTOOLS_SORT } from '../../modules/samtools_sort.nf'
include { SAMTOOLS_INDEX } from '../../modules/samtools_index.nf'
include { CLAIR3 } from '../../modules/clair3.nf'
include { WHATSHAP_PHASE } from '../../modules/whatshap_phase.nf'
include { ENSEMBL_VEP } from '../../modules/ensembl_vep.nf'
include { GENMOD_SCORE } from '../../modules/genmod_score.nf'
include { HIFIASM } from '../../modules/hifiasm.nf'
include { SNIFFLES } from '../../modules/sniffles.nf'
include { MODKIT_PILEUP } from '../../modules/modkit_pileup.nf'
include { MOSDEPTH } from '../../modules/mosdepth.nf'

workflow {
    main:
    // INN: FASTQ
    reads = channel.fromPath(params.reads, checkIfExists: true)
    // REF: Reference genome
    ref = file(params.ref, checkIfExists: true)
    // ANNOT: Gene model, ClinVar and ranking model
    annot = file(params.annot, checkIfExists: true)

    // MAP: Long-read alignment (minimap2)
    MINIMAP2(reads, ref)

    // SORT: Sorting (samtools sort)
    SAMTOOLS_SORT(MINIMAP2.out.sam)

    // INDEX: Indexing (samtools index)
    SAMTOOLS_INDEX(SAMTOOLS_SORT.out.bam)

    // SNV: Small variants (Clair3)
    CLAIR3(SAMTOOLS_INDEX.out.bam_bai, ref)

    // PHASE: Phasing (WhatsHap)
    WHATSHAP_PHASE(CLAIR3.out.vcf, SAMTOOLS_INDEX.out.bam_bai, ref)

    // VEP: Annotation (Ensembl VEP)
    ENSEMBL_VEP(WHATSHAP_PHASE.out.vcf, ref, annot)

    // RANK: Ranking (Genmod)
    GENMOD_SCORE(ENSEMBL_VEP.out.vcf, annot)

    // ASM: Assembly (hifiasm)
    HIFIASM(reads)

    // SV: Structural variants (Sniffles)
    SNIFFLES(SAMTOOLS_INDEX.out.bam_bai)

    // METH: Methylation (modkit)
    MODKIT_PILEUP(SAMTOOLS_INDEX.out.bam_bai, ref)

    // DEPTH: Coverage (mosdepth)
    MOSDEPTH(SAMTOOLS_INDEX.out.bam_bai)

    publish:
    // UT: VCF
    vcf = GENMOD_SCORE.out.vcf
    // SV_VCF: Structural variants
    strukturvarianter = SNIFFLES.out.vcf
    // BED: Methylation
    metylering = MODKIT_PILEUP.out.bed
    // FASTA: Genome
    genom = HIFIASM.out.fasta
    // REPORT: Coverage report
    dekning = MOSDEPTH.out.summary
}

output {
    vcf {
        path 'vcf'
    }
    strukturvarianter {
        path 'strukturvarianter'
    }
    metylering {
        path 'metylering'
    }
    genom {
        path 'genom'
    }
    dekning {
        path 'dekning'
    }
}

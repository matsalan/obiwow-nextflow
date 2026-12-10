include { MINIMAP2 }       from '../modules/minimap2.nf'
include { SAMTOOLS_SORT }  from '../modules/samtools_sort.nf'
include { SAMTOOLS_INDEX } from '../modules/samtools_index.nf'
include { CLAIR3 }         from '../modules/clair3.nf'
include { WHATSHAP_PHASE } from '../modules/whatshap_phase.nf'
include { ENSEMBL_VEP }    from '../modules/ensembl_vep.nf'
include { GENMOD_SCORE }   from '../modules/genmod_score.nf'
include { SNIFFLES }       from '../modules/sniffles.nf'
include { MODKIT_PILEUP }  from '../modules/modkit_pileup.nf'
include { MOSDEPTH }       from '../modules/mosdepth.nf'
include { HIFIASM }        from '../modules/hifiasm.nf'

workflow {
    main:
    reads = channel.fromPath(params.reads, checkIfExists: true)
    ref = file(params.ref, checkIfExists: true)
    annot = file(params.annot, checkIfExists: true)

    // Write the connections here.

    publish:
    vcf = channel.empty()
    structural_variants = channel.empty()
    methylation = channel.empty()
    genome = channel.empty()
    coverage = channel.empty()
}

output {
    vcf {
        path 'vcf'
    }
    structural_variants {
        path 'structural_variants'
    }
    methylation {
        path 'methylation'
    }
    genome {
        path 'genome'
    }
    coverage {
        path 'coverage'
    }
}

// Your own pipeline. It starts with one process: add yours below, and connect them in the workflow.
// Run it from this folder:  nextflow run main.nf
//
// Data you can use (see data/README.md):
//   data/sarscov2_test_1.fastq.gz, data/sarscov2_test_2.fastq.gz   real reads from SARS-CoV-2
//   data/sarscov2_genome.fasta                                      its reference genome
//   data/chr21_long.fastq.gz, data/chr21_short_{1,2}.fastq.gz       synthetic human reads with hidden SVs
//   data/chr21_region.fasta, data/chr21_truth.vcf                   their reference, and the answer
//   ../data/                                                        the synthetic data from the exercises
// Use public or synthetic data only, never patient data.

params.reads = 'data/sarscov2_test_1.fastq.gz'

process STATS {
    container 'quay.io/biocontainers/seqkit:2.14.0--hb192632_0'

    input:
    path reads

    output:
    path 'stats.txt', emit: stats

    script:
    """
    seqkit stats ${reads} > stats.txt
    """
}

workflow {
    main:
    reads = channel.fromPath(params.reads, checkIfExists: true)
    STATS(reads)

    publish:
    stats = STATS.out.stats
}

output {
    stats {
        path 'stats'
    }
}

# Test data

Small files to play with. Use public or synthetic data only, never patient data.

## SARS-CoV-2 (real reads)

From [nf-core/test-datasets](https://github.com/nf-core/test-datasets)
(branch `modules`, `data/genomics/sarscov2/`), copied under the MIT licence in `LICENSE`.

| File | Contents |
|---|---|
| `sarscov2_test_1.fastq.gz`, `sarscov2_test_2.fastq.gz` | 100 paired Illumina reads from SARS-CoV-2 |
| `sarscov2_genome.fasta` | The SARS-CoV-2 reference genome (MT192765.1) |

## Human chr21 with structural variants (synthetic reads)

A real piece of the human genome, GRCh38 chr21:30,000,001-30,150,000 (150 kb), from
nf-core/test-datasets (`data/genomics/homo_sapiens/genome/chr21/`, MIT).
We planted the variants below and simulated reads from two chromosome copies,
so the reads come from no real person. Made by `data/lag_lekedata.py` in the repository.

| File | Contents |
|---|---|
| `chr21_region.fasta` | The reference: the region as it is in GRCh38 (contig `chr21_region`) |
| `chr21_long.fastq.gz` | Nanopore-like long reads, 3-15 kb, about 4 % errors, 20x |
| `chr21_short_1.fastq.gz`, `chr21_short_2.fastq.gz` | Illumina-like paired reads, 2 x 150 bp, 20x |
| `chr21_truth.vcf` | The answer: what we planted |

What is hidden in the reads (positions on `chr21_region`):

| Position | Variant | On |
|---|---|---|
| 15,001-17,000 | Deletion, 2,000 bp | both copies |
| 30,001-35,000 | Inversion, 5,000 bp | one copy |
| 77,653 | GA repeat, 8 units grown by 40 more | one copy |
| 90,001-91,200 | Inversion, 1,200 bp | both copies |
| 110,001-110,800 | Deletion, 800 bp | one copy |
| 130,001-132,500 | Tandem duplication, 2,500 bp | one copy |

Try to find them, for example with minimap2 and Sniffles on the long reads, or BWA
and an SV caller such as Manta or Delly on the short reads. Inversions are hard to see
with short reads.

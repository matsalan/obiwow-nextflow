# Plan, build and troubleshoot bioinformatics pipelines with Nextflow

Exercises from the workshop at the Oslo Bioinformatics Workshop Week 2026.
You connect ready-made processes into a pipeline, in four levels, and then
build a pipeline of your own. Everything runs in a GitHub Codespace, so there
is nothing to install.

## Start

1. Open **<https://codespaces.new/matsalan/obiwow-nextflow>** on a laptop and
   sign in with GitHub.
2. Choose **Create codespace**. The first start takes a few minutes, while
   Nextflow is installed.
3. Check that it works in the terminal:

   ```bash
   nextflow -version
   ```

A Codespace lives on GitHub's servers. Don't upload any sensitive data to it.

## The four levels

Each level has its own folder with a `main.nf`. The processes are already
included. Your job is to connect them.

| Level | Folder | What you build |
|---|---|---|
| 1. The order | `level1/` | Reads to variants: align, sort, index, call |
| 2. The data types | `level2/` | The same, with quality control, a reference and a gene panel |
| 3. Rare disease | `level3/` | A whole analysis for one patient, from reads to ranked variants |
| 4. Long reads | `level4/` | Long reads, with branches: phasing, structural variants, methylation, assembly |

For each level:

1. Open `levelN/main.nf`.
2. Hover over a process name to see what it takes in and gives out.
3. Connect the processes under `// Write the connections here.`, and connect
   the results in the `publish:` block. For example:

   ```groovy
   BWA_MEM(reads, ref)                  // run a step
   SAMTOOLS_SORT(BWA_MEM.out.sam)       // use its output in the next step
   ```

4. Run the check in the terminal:

   ```bash
   ./check.sh 1
   ```

   It runs your pipeline on the test data, and tells you whether the pipeline
   found the target variant.

If a process gets the wrong kind of input, the message says what it needs and
what it got, for example
`SAMTOOLS_SORT needs SAM (unsorted), but got FASTQ (reads)`.

### How the exercises run

The real tools (BWA, GATK and the others) are not installed in the Codespace.
`check.sh` runs Nextflow with `-stub`: each process checks that its inputs are
of the right type, and then gives the ready-made answer from a real run. The
command the real tool would run is in the `script:` block of each module in
`modules/`.

### Solutions

`solutions/levelN/main.nf` has one solution for each level. Run it with:

```bash
./check.sh 1 solution
```

## Your own pipeline

`my-pipeline/` starts with one process that runs a real tool in a container.
Add your own processes and connect them:

```bash
cd my-pipeline
nextflow run main.nf
```

`my-pipeline/data/` has small public data sets to try it on. See
`my-pipeline/data/README.md`.

## If something goes wrong

| Problem | Try this |
|---|---|
| `nextflow: command not found` | Wait until the setup is done, then open a new terminal. If that does not help, run `bash .devcontainer/setup.sh` and open a new terminal. |
| `No VCF file found` | Connect the output of the variant calling to `vcf` in the `publish:` block. |
| A process `needs … but got …` | The process got its input from the wrong step. Hover over the process name to see what it takes in. |
| A run stops with an error | The details are in `levelN/.nextflow.log`. |

## What is in this repository

| Path | Contents |
|---|---|
| `level1/` to `level4/` | The exercises |
| `solutions/` | One solution for each level |
| `modules/` | The processes, one tool in each file |
| `data/` | The test data: a small made-up chromosome (`chr1`, 5,000 bases), reads and the target variant |
| `exercise/` | The ready-made answers that the processes give in the exercises |
| `my-pipeline/` | The start of your own pipeline, with real tools in containers |
| `check.sh` | Runs a level and checks the result |

The test data is made for the exercises and comes from no real person.

## Learn more

- [Nextflow training](https://training.nextflow.io)
- [nf-core modules](https://nf-co.re/modules), ready-made processes for most tools
- [BioContainers](https://biocontainers.pro), containers for bioinformatics tools

## Licence

[MIT](LICENSE). Use it, change it and share it.

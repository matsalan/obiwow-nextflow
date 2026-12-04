# The cards as code

Connect the processes in `levelN/main.nf`, and run in the terminal:

```bash
./check.sh 1
```

Hover over a process name to see what it takes in and gives out.
The tools are exercises here: they check their inputs and give a ready-made answer.

## Your own pipeline

`my-pipeline/` starts with one process that runs a real tool in a container.
Add your own processes and connect them:

```bash
cd my-pipeline
nextflow run main.nf
```

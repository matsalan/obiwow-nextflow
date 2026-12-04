clair3_bin=$(dirname "$(command -v run_clair3.sh)")
export PATH="$clair3_bin:$PATH"
run_clair3.sh \
    --bam_fn=sortert.bam \
    --ref_fn=referanse/referanse.fa \
    --threads=2 \
    --platform=ont \
    --model_path="$clair3_bin/models/r1041_e82_400bps_sup_v520" \
    --include_all_ctgs \
    --sample_name=prove \
    --output="$PWD/clair3"
cp clair3/merge_output.vcf.gz smaa_varianter.vcf.gz

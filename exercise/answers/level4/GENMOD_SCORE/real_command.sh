printf 'F1\tsample\t0\t0\t1\t2\n' > family.ped
genmod score --score_config annotation/rank_model.ini --family_file family.ped annotated.vcf.gz | bgzip > ranked.vcf.gz

printf 'F1\tprove\t0\t0\t1\t2\n' > familie.ped
genmod score --score_config annotering/rangering.ini --family_file familie.ped annotert.vcf.gz | bgzip > rangert.vcf.gz

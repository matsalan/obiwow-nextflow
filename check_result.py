"""Did the run find the target variant? Used by check.sh.

python3 check_result.py level1/results 1
"""

import gzip
import json
import sys
from pathlib import Path

LEVELS = {1: "The order", 2: "The data types", 3: "Rare disease", 4: "Long reads"}
DATA = {4: "data/long_reads"}
SLACK = 10  # a deletion's ends may be called a few bases off


def read_vcf(path):
    with gzip.open(path, "rt", encoding="utf-8", errors="replace") as f:
        for line in f:
            if line.startswith("#"):
                continue
            cols = line.rstrip("\n").split("\t")
            if len(cols) < 8:
                continue
            info = dict(item.partition("=")[::2] for item in cols[7].split(";"))
            ref, alt = cols[3], cols[4]
            svlen = info.get("SVLEN", "").lstrip("-")
            if svlen.isdigit():
                svlen = int(svlen)
            else:
                svlen = abs(len(ref) - len(alt)) if max(len(ref), len(alt)) > 50 else None
            yield {"chrom": cols[0], "pos": int(cols[1]), "ref": ref, "alt": alt, "svlen": svlen}


def matches(v, hit):
    if hit.get("type") == "DEL":
        return (
            v["chrom"] == hit["chrom"]
            and abs(v["pos"] - hit["pos"]) <= SLACK
            and v["svlen"] is not None
            and abs(v["svlen"] - hit["length"]) <= SLACK
        )
    return (v["chrom"], v["pos"], v["ref"], v["alt"]) == (hit["chrom"], hit["pos"], hit["ref"], hit["alt"])


def name(hit):
    if hit.get("type") == "DEL":
        return f"the {hit['length']}-base deletion"
    return f"{hit['ref']}>{hit['alt']} at {hit['pos']}"


def main():
    results, level = Path(sys.argv[1]), int(sys.argv[2])
    vcfs = sorted((results / "vcf").glob("*.vcf.gz"))
    if not vcfs:
        print("No VCF file found. Is the output of the variant calling connected to «vcf» in the publish block?")
        return 1
    others = sorted(p for p in results.glob("*/*.vcf.gz") if p.parent.name != "vcf")
    variants = [v for path in [vcfs[0], *others] for v in read_vcf(path)]
    truth = json.loads((Path(DATA.get(level, "data")) / "truth.json").read_text(encoding="utf-8"))
    hits = truth.get("hits", [truth])
    found = [hit for hit in hits if any(matches(v, hit) for v in variants)]

    if len(found) == len(hits):
        if len(hits) > 1:
            print(f"You found both hits: {name(hits[0])} and {name(hits[1])}, one on each chromosome!")
        else:
            hit = hits[0]
            print(f"You found the target variant: {hit['chrom']}:{hit['pos']} {hit['ref']}>{hit['alt']}!")
        if level + 1 in LEVELS:
            print(
                f"Compare your code with solutions/level{level}/main.nf, and go on to "
                f"level {level + 1}, «{LEVELS[level + 1]}»."
            )
        return 0
    if found:
        missing = [hit for hit in hits if hit not in found]
        print(f"You found {name(found[0])}, but not {name(missing[0])}.")
    elif variants:
        target = "the target variants" if len(hits) > 1 else "the target variant"
        print(f"The pipeline found {len(variants)} variant(s), but not {target}.")
    else:
        print("The pipeline ran, but found no variants.")
    return 1


if __name__ == "__main__":
    sys.exit(main())

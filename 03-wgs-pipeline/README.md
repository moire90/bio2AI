# Module 03 — Whole Genome Sequencing (WGS) Pipeline

## Overview

Build a complete WGS analysis pipeline from raw FASTQ reads to variant calls in VCF format, using AI agents to design and orchestrate each step.

---

## Learning Objectives

- Align reads to a reference genome with BWA-MEM2
- Process alignments with samtools (sort, index, markdup)
- Call variants using GATK HaplotypeCaller
- Filter and annotate variants
- Use OmO planner mode to design reusable pipeline skills

---

## Pipeline: FASTQ to VCF

```
FASTQ → QC → Alignment → Sort/Index → Mark Duplicates → BQSR → Variant Calling → Filtering → VCF
```

### 1. Read Alignment

- Reference genome preparation (BWA index)
- BWA-MEM2 alignment
- SAM to BAM conversion

### 2. BAM Processing

- Sorting and indexing with samtools
- Marking duplicates with GATK MarkDuplicates
- Base Quality Score Recalibration (BQSR)

### 3. Variant Calling

- GATK HaplotypeCaller (GVCF mode)
- Joint genotyping with GenotypeGVCFs
- SNP and INDEL separation

### 4. Variant Filtering

- GATK VariantFiltration (hard filters)
- VQSR (Variant Quality Score Recalibration) overview
- bcftools stats for QC

### 5. Variant Annotation

- SnpEff / ANNOVAR for functional annotation
- ClinVar and dbSNP cross-reference

---

## Tools

| Tool | Purpose | Install |
|---|---|---|
| BWA-MEM2 | Read alignment | `conda install -c bioconda bwa-mem2` |
| samtools | BAM processing | `conda install -c bioconda samtools` |
| GATK | Variant calling | `conda install -c bioconda gatk4` |
| bcftools | VCF manipulation | `conda install -c bioconda bcftools` |
| SnpEff | Variant annotation | `conda install -c bioconda snpeff` |

---

## Agent Skills

Reusable OmO agent skills for this pipeline are in the [`skills/`](skills/) directory.

---

## Pipeline Scripts

Pipeline configuration and wrapper scripts are in the [`pipeline/`](pipeline/) directory.

---

## Using OmO Planner Mode

```
# In OpenCode, press Tab to enter planner mode, then:
Design an agent skill that runs BWA-MEM2 alignment on paired-end FASTQ files,
sorts the output BAM, marks duplicates, and indexes the final BAM.
Input: R1.fastq.gz, R2.fastq.gz, reference.fa
Output: sample.dedup.sorted.bam + .bai index
```

---

## References

- [GATK Best Practices](https://gatk.broadinstitute.org/hc/en-us/sections/360007226651-Best-Practices-Workflows)
- [BWA-MEM2 GitHub](https://github.com/bwa-mem2/bwa-mem2)
- [samtools documentation](http://www.htslib.org/doc/samtools.html)

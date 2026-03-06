# Module 04 — RNA-seq Pipeline

## Overview

Build an RNA-seq analysis pipeline from FASTQ reads to gene-level quantification, using AI agents to automate and optimize each step.

---

## Learning Objectives

- Align RNA-seq reads with STAR or HISAT2
- Quantify gene expression with featureCounts or Salmon
- Understand alignment-based vs alignment-free quantification
- Generate count matrices for downstream analysis
- Use OpenCode to help design and run pipeline scripts

---

## Pipeline: FASTQ to Quantification

```
FASTQ → QC → Alignment (STAR/HISAT2) → Quantification (featureCounts/Salmon) → Count Matrix
```

### 1. Reference Preparation

- Genome FASTA + GTF annotation download
- STAR genome index generation
- Salmon index from transcriptome

### 2. Read Alignment (Alignment-based)

- STAR 2-pass alignment
- HISAT2 as alternative aligner
- BAM sorting and indexing

### 3. Gene Quantification

- featureCounts for gene-level counts from BAM
- HTSeq-count as alternative
- Strand-specificity considerations

### 4. Alignment-Free Quantification

- Salmon quasi-mapping mode
- TPM vs raw counts
- tximport for downstream compatibility

### 5. Quality Metrics

- RSeQC for RNA-seq specific QC
- Gene body coverage, read distribution
- PCA and sample correlation plots

---

## Tools

| Tool | Purpose | Install |
|---|---|---|
| STAR | Splice-aware alignment | `conda install -c bioconda star` |
| HISAT2 | Alternative aligner | `conda install -c bioconda hisat2` |
| Salmon | Alignment-free quantification | `conda install -c bioconda salmon` |
| featureCounts | Gene counting from BAM | `conda install -c bioconda subread` |
| RSeQC | RNA-seq quality control | `conda install -c bioconda rseqc` |

---

## Pipeline Scripts

Pipeline configuration and wrapper scripts are in the [`pipeline/`](pipeline/) directory.

---

## Using OpenCode for This Pipeline

You can use OpenCode to help write and debug pipeline scripts. Example prompts:

```
Write a bash script that runs STAR 2-pass alignment on paired-end RNA-seq FASTQ,
then quantifies gene expression with featureCounts using the provided GTF.
Input: R1.fastq.gz, R2.fastq.gz, genome_dir/, annotation.gtf
Output: gene_counts.txt
```

---

## References

- [STAR manual](https://github.com/alexdobin/STAR/blob/master/doc/STARmanual.pdf)
- [Salmon documentation](https://salmon.readthedocs.io/)
- [featureCounts/Subread](https://subread.sourceforge.net/)

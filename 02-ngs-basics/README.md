# Module 02 — NGS Basics and FASTQ

## Overview

Introduction to Next-Generation Sequencing (NGS) data. Learn to read, inspect, and assess the quality of FASTQ files.

---

## Learning Objectives

- Understand the FASTQ file format and quality encoding (Phred scores)
- Run quality control checks with FastQC
- Trim and filter reads with fastp or Trimmomatic
- Understand paired-end vs single-end reads
- Navigate public sequencing databases (SRA, ENA)

---

## Topics

### 1. FASTQ Format

- Structure: header, sequence, separator, quality
- Phred+33 quality encoding
- Paired-end naming conventions (`_R1`, `_R2`)

### 2. Quality Control

- Installing and running FastQC
- Interpreting FastQC reports (per-base quality, adapter content, GC distribution)
- MultiQC for batch reports

### 3. Read Trimming and Filtering

- fastp: adapter removal, quality trimming, length filtering
- Before/after QC comparison

### 4. Downloading Public Data

- Using SRA Toolkit (`fasterq-dump`)
- Finding datasets on NCBI GEO / SRA

---

## Tools

| Tool | Purpose | Install |
|---|---|---|
| FastQC | Quality control reports | `conda install -c bioconda fastqc` |
| MultiQC | Aggregate QC reports | `conda install -c bioconda multiqc` |
| fastp | Read trimming and filtering | `conda install -c bioconda fastp` |
| SRA Toolkit | Download public FASTQ data | `conda install -c bioconda sra-tools` |

---

## Demo Files

Demo scripts are in the [`demo/`](demo/) directory.

---

## Exercises

> *Coming soon*

---

## References

- [FASTQ format specification](https://en.wikipedia.org/wiki/FASTQ_format)
- [FastQC documentation](https://www.bioinformatics.babraham.ac.uk/projects/fastqc/)
- [fastp GitHub](https://github.com/OpenGene/fastp)

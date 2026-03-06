# Module 02 — NGS Basics and FASTQ

## Overview

Introduction to Next-Generation Sequencing (NGS) data. Learn to read, inspect, and assess the quality of FASTQ files.

---

## Learning Objectives

- Understand the FASTQ file format and quality encoding (Phred scores)
- Use basic Linux commands to inspect FASTQ files
- Use AI tools to analyze FASTQ files and generate reports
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

---

### 2. Practice Data (For Formal Students Only)

Download the practice FASTQ files from the shared Google Drive:

> **Source:** https://drive.google.com/drive/folders/1gNdORum5cLykZsI3XJKz0r5NrtyS16gY?usp=sharing

**Instructions:**
1. Click the link above (requires institutional email access)
2. Download the FASTQ files to your local `data/` directory
3. Extract any compressed files (`gunzip *.gz`)

Expected files:
- `sample_R1.fastq` — Forward reads
- `sample_R2.fastq` — Reverse reads

---

### 3. Basic Linux Commands for FASTQ Files

Use these commands to inspect FASTQ files directly in the terminal:

| Command | Description | Example |
|---|---|---|
| `cat` | Display entire file | `cat sample_R1.fastq` |
| `head -n 4` | Show first 4 lines (1 read) | `head -n 4 sample_R1.fastq` |
| `tail -n 4` | Show last 4 lines (1 read) | `tail -n 4 sample_R1.fastq` |
| `wc -l` | Count total lines | `wc -l sample_R1.fastq` |
| `wc -l` divided by 4 | Count number of reads | `wc -l sample_R1.fastq \| awk '{print $1/4}'` |
| `zcat` | View compressed FASTQ | `zcat sample_R1.fastq.gz \| head -n 4` |
| `gzcat` | Alternative to view gzipped files | `gzcat sample_R1.fastq.gz \| head -n 4` |
| `ls -lh` | Check file sizes | `ls -lh *.fastq*` |
| `grep "@" -c` | Count reads (headers) | `grep "@" -c sample_R1.fastq` |

**Example Workflow:**

```bash
# Navigate to your data directory
cd data

# View the first read (4 lines)
head -n 4 sample_R1.fastq

# Count total number of reads
wc -l sample_R1.fastq | awk '{print "Total lines: " $1; print "Total reads: " $1/4}'

# Check file sizes
ls -lh

# View quality scores of first read
head -n 4 sample_R1.fastq | tail -n 1
```

---

### 4. Using AI to Inspect FASTQ Files

You can use OpenCode to analyze your FASTQ files. Here is a practical example:

**Prompt Example:**

```
Analyze the FASTQ files in the current directory.
List all FASTQ files, show their sizes, count the number of reads in each file,
and provide a summary report including:
1. File names and sizes
2. Number of reads per file
3. First read sequence and quality scores
4. Any potential quality issues based on the data
```

**Or use Ultrawork mode for deeper analysis:**

```
ulw Analyze all FASTQ files in the current directory, check quality metrics,
identify any issues, and generate a comprehensive QC summary report.
```

---

### 5. Quality Control

- Installing and running FastQC
- Interpreting FastQC reports (per-base quality, adapter content, GC distribution)
- MultiQC for batch reports

### 6. Read Trimming and Filtering

- fastp: adapter removal, quality trimming, length filtering
- Before/after QC comparison

### 7. Downloading Public Data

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

# Data Resources

This directory contains instructions for downloading sample datasets used in the bio2AI course.

> **Note:** Raw sequencing data files are large (multi-GB). Do NOT commit data files to this repository. Download them to a local `data/` directory that is excluded by `.gitignore`.

---

## Sample Datasets

### For Module 02 (NGS Basics)

Small FASTQ files for practice:

```bash
# Download a small paired-end WGS sample from SRA
conda activate opencode-course
conda install -c bioconda sra-tools -y
fasterq-dump SRR000001 --split-files -O data/
```

### For Module 03 (WGS Pipeline)

- Reference genome: GRCh38 (hg38)
  ```bash
  wget https://ftp.ensembl.org/pub/release-110/fasta/homo_sapiens/dna/Homo_sapiens.GRCh38.dna.primary_assembly.fa.gz
  ```
- Known sites for BQSR: download from GATK resource bundle

### For Module 04 (RNA-seq Pipeline)

- Reference transcriptome and GTF from Ensembl or GENCODE
- Example RNA-seq dataset from GEO/SRA

### For Module 05 (DEA and GSEA)

- Pre-built count matrix from Module 04 output
- MSigDB gene sets: https://www.gsea-msigdb.org/gsea/msigdb/

### For Module 06 (ML for NGS)

- TCGA gene expression: https://portal.gdc.cancer.gov/
- CCLE data: https://depmap.org/portal/download/all/

---

## Storage Recommendations

| Dataset | Approx Size | Storage |
|---|---|---|
| Small FASTQ (practice) | 100 MB - 1 GB | Local SSD |
| Reference genome (hg38) | 3 GB | Local SSD |
| TCGA expression matrix | 500 MB - 2 GB | Local SSD |
| Full WGS FASTQ | 30 - 100 GB | External drive |

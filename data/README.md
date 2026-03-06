# Data Resources

This directory contains instructions for downloading sample datasets used in the bio2AI course.

> **Note:** Raw sequencing data files are large (multi-GB). Do NOT commit data files to this repository. Download them to a local `data/` directory that is excluded by `.gitignore`.

---

## Sample Datasets

### For Module 02 (NGS Basics)

Small FASTQ files for practice (RNA-seq sample):

```bash
# Download from Google Drive (see below)
# OR from SRA:
conda activate bio2AI-course
conda install -c bioconda sra-tools -y
fasterq-dump SRR000001 --split-files -O data/
```

**Practice Data (For Formal Students - RNA-seq Sample):**

Download RNA-seq FASTQ files from the shared Google Drive:

> **Source:** https://drive.google.com/drive/folders/1gNdORum5cLykZsI3XJKz0r5NrtyS16gY?usp=sharing

Instructions:
1. Click the link above (requires institutional email access)
2. Download FASTQ files to your `data/` directory
3. Extract: `gunzip *.gz`

### For Module 03 (WGS Pipeline)

**Reference Genome (GRCh38/hg38):**

```bash
# Download reference genome
wget https://ftp.ensembl.org/pub/release-110/fasta/homo_sapiens/dna/Homo_sapiens.GRCh38.dna.primary_assembly.fa.gz
gunzip Homo_sapiens.GRCh38.dna.primary_assembly.fa.gz

# Download annotation (GTF)
wget https://ftp.ensembl.org/pub/release-110/gtf/homo_sapiens/Homo_sapiens.GRCh38.110.gtf.gz
gunzip Homo_sapiens.GRCh38.110.gtf.gz
```

**Known Sites for BQSR (GATK):**

```bash
# Download from GATK resource bundle or use these direct links
# dbsnp
wget https://ftp.ncbi.nih.gov/snp/organisms/human_9606/VCF/All_20180418.vcf.gz
# 1000G gold standard indels
wget https://ftp.broadinstitute.org/bundle/hg38/1000G_phase1.indels.hg38.vcf.gz
# Mills indels
wget https://ftp.broadinstitute.org/bundle/hg38/Mills_and_1000G_gold_standard.indels.hg38.vcf.gz
```

**VEP Cache for Annotation:**

```bash
# VEP cache (required for Ensembl VEP annotation)
# Download via VEP installer or directly:
vep_install --species homo_sapiens --release 110 --cache
```

**Practice Data (For Formal Students - Coming Soon):**

> **Status:** WGS sample data will be available soon. Please check back later or use the RNA-seq sample above for practice.

Alternatively, download a WGS sample from SRA:

```bash
conda activate bio2AI-course
conda install -c bioconda sra-tools -y
# Example: NA12878 (Human)
fasterq-dump SRR000001 --split-files -O data/
```

### For Module 04 (RNA-seq Pipeline)

**Reference Transcriptome:**

```bash
# Download from Ensembl
wget https://ftp.ensembl.org/pub/release-110/fasta/homo_sapiens/cdna/Homo_sapiens.GRCh38.cdna.all.fa.gz
wget https://ftp.ensembl.org/pub/release-110/gtf/homo_sapiens/Homo_sapiens.GRCh38.110.gtf.gz
```

**Practice Data (For Formal Students - RNA-seq Sample):**

Use the same Google Drive link as Module 02:

> **Source:** https://drive.google.com/drive/folders/1gNdORum5cLykZsI3XJKz0r5NrtyS16gY?usp=sharing

Or download from SRA:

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

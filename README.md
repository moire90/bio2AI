# bio2AI

**From Biology to AI** — A hands-on bioinformatics course for medical students.

Learn to set up an AI-powered coding environment, build NGS analysis pipelines with AI agent assistance, and apply machine learning to genomic data.

---

## Instructor

**Sin-Hua Moi** 
, Assistant Professor, Graduate Institute of Clinical Medicine, College of Medicine
Kaohsiung Medical University, Kaohsiung, Taiwan

---

## Course Modules

| Module | Topic | Description |
|---|---|---|
| [01 — Installation](01-installation/) | Environment Setup | WSL2/macOS, Anaconda, OpenCode, Oh My OpenCode |
| [02 — NGS Basics](02-ngs-basics/) | FASTQ and Quality Control | Read FASTQ files, run FastQC, understand NGS data |
| [03 — WGS Pipeline](03-wgs-pipeline/) | Whole Genome Sequencing | FASTQ to alignment to variant calling to VCF |
| [04 — RNA-seq Pipeline](04-rnaseq-pipeline/) | RNA Sequencing | FASTQ to alignment to quantification |
| [05 — DEA and GSEA](05-dea-gsea/) | Differential Expression | DEA + GSEA2 analysis for RNA-seq results |
| [06 — ML for NGS](06-ml-ngs/) | Machine Learning | ML applications on TCGA/CCLE genomic data |

---

## Data Resources
Sample datasets and download instructions are in the [data/](data/) directory.

---

## How this course uses AI agents

This course leverages [OpenCode](https://opencode.ai) with the [Oh My OpenCode](https://github.com/code-yeongyu/oh-my-opencode) plugin to provide AI-assisted bioinformatics workflows.

Students will learn to:

- Use `ulw` (ultrawork) mode for autonomous pipeline construction
- Use **Planner mode** (Prometheus) to design agent skills for complex pipelines
- Delegate sub-tasks to specialized AI agents (Oracle, Librarian, Explore)
- Build reusable agent skills for repetitive bioinformatics tasks

---

## Quick Start

```bash
git clone https://github.com/moire90/bio2AI.git
cd bio2AI
bash 01-installation/install.sh
```

Or follow the manual guide in [01-installation/README.md](01-installation/README.md).

---

## License

This course is licensed under the [MIT License](LICENSE).

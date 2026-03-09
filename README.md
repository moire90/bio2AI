# bio2AI

**From Biology to AI** — A hands-on bioinformatics course for medical students, biologists or clinicians with little or no coding background.

Learn to set up an AI-powered coding environment, build NGS analysis pipelines with AI agent assistance, and apply machine learning to genomic data. Choose your AI coding assistant: **OpenCode**, **Gemini CLI**, or **Claude Code**.

---

## Instructor

**Sin-Hua Moi**, Assistant Professor, Graduate Institute of Clinical Medicine, College of Medicine
Kaohsiung Medical University, Kaohsiung, Taiwan

---

## Course Modules

| Module | Topic | Description |
|---|---|---|
| [01 — Installation](01-installation/) | Environment Setup | WSL2/macOS, Anaconda, AI CLI (OpenCode / Gemini CLI / Claude Code) |
| [02 — NGS Basics](02-ngs-basics/) | FASTQ and Quality Control | Read FASTQ files, run FastQC, understand NGS data |
| [03 — WGS Pipeline](03-wgs-pipeline/) | Whole Genome Sequencing | FASTQ to alignment to variant calling to VCF |
| [04 — RNA-seq Pipeline](04-rnaseq-pipeline/) | RNA Sequencing | FASTQ to alignment to quantification |
| [05 — DEA and GSEA](05-dea-gsea/) | Differential Expression | DEA + GSEA2 analysis for RNA-seq results |
| [06 — ML for NGS](06-ml-ngs/) | Machine Learning | ML applications on TCGA/CCLE genomic data |

---

## Data Resources
Sample datasets and download instructions are in the [data/](data/) directory.

---

## How this course uses AI

This course supports three AI coding assistants — pick the one that fits you best:

| Tool | Best for | Free tier? |
|---|---|---|
| [OpenCode](https://opencode.ai) | Multi-model flexibility (Claude, OpenAI, Gemini) | Yes (MiniMax) |
| [Gemini CLI](https://geminicli.com/docs/) | Free access with a Google account | Yes (1k req/day) |
| [Claude Code](https://docs.anthropic.com/en/docs/claude-code/getting-started) | Claude-focused workflow | No (Pro $20/mo) |

Students will learn to:

- Write effective prompts for bioinformatics tasks
- Use AI to write, debug, and explain code
- Build NGS analysis pipelines with AI assistance
- (Optional, OpenCode only) Add Oh My OpenCode for advanced multi-agent features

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

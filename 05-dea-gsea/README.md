# Module 05 — Differential Expression Analysis and GSEA

## Overview

Perform differential expression analysis (DEA) on RNA-seq count data and identify enriched biological pathways using Gene Set Enrichment Analysis (GSEA2).

---

## Learning Objectives

- Perform DEA with DESeq2 and edgeR
- Understand normalization, dispersion estimation, and statistical testing
- Visualize results with volcano plots, MA plots, and heatmaps
- Run GSEA2 / fgsea for pathway enrichment
- Interpret enrichment results using MSigDB gene sets

---

## Topics

### 1. Count Matrix Preparation

- Importing counts from Module 04 output
- Sample metadata and experimental design
- Filtering low-count genes

### 2. Differential Expression with DESeq2

- DESeqDataSet construction
- Size factor normalization
- Dispersion estimation and shrinkage
- Wald test and results extraction
- Log2 fold change shrinkage (apeglm)

### 3. Differential Expression with edgeR

- DGEList construction
- TMM normalization
- Quasi-likelihood F-test
- Comparison with DESeq2 results

### 4. Visualization

- Volcano plots (EnhancedVolcano)
- MA plots
- Heatmaps of top DE genes (pheatmap/ComplexHeatmap)
- PCA of samples

### 5. Gene Set Enrichment Analysis (GSEA2)

- Ranked gene list preparation
- fgsea for fast preranked GSEA
- MSigDB gene set collections (Hallmark, C2, C5)
- Enrichment score plots
- Leading edge analysis

### 6. Over-Representation Analysis (ORA)

- clusterProfiler for GO and KEGG enrichment
- Dot plots and enrichment maps
- Comparison across conditions

---

## Tools

| Tool | Purpose | Install |
|---|---|---|
| DESeq2 | Differential expression (R) | `conda install -c bioconda bioconductor-deseq2` |
| edgeR | Differential expression (R) | `conda install -c bioconda bioconductor-edger` |
| fgsea | Fast GSEA (R) | `conda install -c bioconda bioconductor-fgsea` |
| clusterProfiler | ORA and GSEA (R) | `conda install -c bioconda bioconductor-clusterprofiler` |
| EnhancedVolcano | Volcano plots (R) | `conda install -c bioconda bioconductor-enhancedvolcano` |

---

## Scripts

Analysis scripts are in the [`scripts/`](scripts/) directory.

---

## References

- [DESeq2 vignette](https://bioconductor.org/packages/release/bioc/vignettes/DESeq2/inst/doc/DESeq2.html)
- [fgsea tutorial](https://bioconductor.org/packages/release/bioc/vignettes/fgsea/inst/doc/fgsea-tutorial.html)
- [MSigDB gene sets](https://www.gsea-msigdb.org/gsea/msigdb/)
- [clusterProfiler book](https://yulab-smu.top/biomedical-knowledge-mining-book/)

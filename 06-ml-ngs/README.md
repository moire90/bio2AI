# Module 06 — Machine Learning for NGS Data

## Overview

Apply machine learning techniques to genomic data from public repositories (TCGA, CCLE). Learn to build classifiers, perform feature selection, and interpret models in a biomedical context.

---

## Learning Objectives

- Download and preprocess TCGA and CCLE datasets
- Perform feature selection on high-dimensional genomic data
- Build classification and regression models with scikit-learn
- Evaluate models with cross-validation and ROC/AUC
- Interpret results in a biological context
- Use OpenCode to help write and debug ML scripts

---

## Topics

### 1. Data Sources

- TCGA: The Cancer Genome Atlas (gene expression, mutations, clinical)
- CCLE: Cancer Cell Line Encyclopedia (expression, drug response)
- Downloading with TCGAbiolinks or GDC API
- CCLE data from DepMap portal

### 2. Data Preprocessing

- Log2 transformation and normalization
- Handling missing values
- Feature filtering (variance threshold, MAD)
- Train/test split strategies for genomic data

### 3. Feature Selection

- Univariate selection (ANOVA F-test)
- Recursive Feature Elimination (RFE)
- L1 regularization (Lasso)
- Feature importance from tree-based models

### 4. Classification Models

- Logistic Regression
- Random Forest
- Support Vector Machine (SVM)
- Gradient Boosting (XGBoost/LightGBM)
- Tumor type classification from expression data

### 5. Model Evaluation

- K-fold cross-validation
- ROC curves and AUC
- Confusion matrix and classification report
- Avoiding data leakage in genomic studies

### 6. Biological Interpretation

- Top features as candidate biomarkers
- Pathway enrichment of selected genes (link to Module 05)
- Survival analysis with top features (Kaplan-Meier)

---

## Tools

| Tool | Purpose | Install |
|---|---|---|
| scikit-learn | ML models and evaluation | `conda install scikit-learn` |
| pandas | Data manipulation | `conda install pandas` |
| XGBoost | Gradient boosting | `conda install -c conda-forge xgboost` |
| matplotlib/seaborn | Visualization | `conda install matplotlib seaborn` |
| TCGAbiolinks | TCGA data download (R) | `conda install -c bioconda bioconductor-tcgabiolinks` |

---

## Notebooks

Jupyter notebooks for ML exercises are in the [`notebooks/`](notebooks/) directory.

---

## Using OpenCode for ML

You can use OpenCode to help write and debug ML scripts. Example prompts:

```
Download TCGA-BRCA gene expression data from GDC, select top 500 most variable genes,
build a Random Forest classifier to predict ER status (positive vs negative),
evaluate with 5-fold CV, plot ROC curve, and list top 20 feature genes.
```

---

## References

- [TCGA via GDC](https://portal.gdc.cancer.gov/)
- [CCLE / DepMap](https://depmap.org/portal/)
- [scikit-learn documentation](https://scikit-learn.org/stable/)
- [ML in genomics review](https://doi.org/10.1038/s41576-019-0122-6)

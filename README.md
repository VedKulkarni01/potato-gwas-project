#  Optimizing GWAS for Complex Traits in Tetraploid Potato
## 🔗 [View Live Dashboard →](https://019c8308-d2d3-b067-f69f-5b6243818956.share.connect.posit.cloud/)
[![R](https://img.shields.io/badge/R-%3E%3D4.0-blue.svg)](https://www.r-project.org/)
[![GWASpoly](https://img.shields.io/badge/GWASpoly-Tetraploid%20GWAS-green.svg)](https://github.com/jendelman/GWASpoly)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

## 📋 Project Overview

This project performs **Genome-Wide Association Studies (GWAS)** on a diversity panel of ~282 tetraploid potato (*Solanum tuberosum*) varieties to identify genetic loci controlling **yield** and **canopy architecture traits**. The study leverages high-throughput UAV-derived phenotyping data and evaluates multiple population structure correction methods to optimize marker-trait associations.

### 🔬 Key Features

- **Tetraploid-aware GWAS** using GWASpoly with additive, general, and dominance models
- **Three population structure methods** compared: PCA, DAPC (Discriminant Analysis of Principal Components), and STRUCTURE
- **BLUEs estimation** (Best Linear Unbiased Estimates) with mixed-effects modeling accounting for year and cultivation system effects
- **Multi-trait analysis**: Yield, Max Height, Average Height, Canopy Area, and Canopy Volume
- **Interactive R Shiny Dashboard** for results exploration

---

## 📂 Repository Structure

```
potato-gwas-project/
│
├── R/                              # Analysis scripts
│   ├── 01_BLUEs_calculation.Rmd    # Phenotype preprocessing & BLUEs estimation
│   ├── 02_DAPC_population.Rmd      # Population structure: PCA + DAPC analysis
│   ├── 03_GWAS_analysis.Rmd        # GWASpoly GWAS across all traits & methods
│   └── app.R                       # Interactive R Shiny dashboard
│
├── data/                           # Input data (not tracked - see Data section)
│   ├── Alldata2016-2018.csv        # Raw phenotype data
│   ├── sharma_genotype_*.csv       # Genotype dosage data
│   └── sharma_SNP_positions.xlsx   # SNP chromosome & position annotations
│
├── docs/                           # Documentation
│   ├── project_proposal.md         # Original project proposal
│   └── methods_summary.md          # Detailed methods description
│
├── figures/                        # Key output figures
├── output/                         # Analysis output files
│
├── README.md
├── .gitignore
└── LICENSE
```

---

## 🧬 Analysis Pipeline

### 1. Phenotype Preprocessing (`01_BLUEs_calculation.Rmd`)
- Load phenotype data for 282 varieties across 3 years (2016-2018) and 2 systems (Organic/Control)
- Handle missing data via replicate/mean imputation
- Calculate **BLUEs** using mixed-effects models: `Trait ~ Genotype + (1|System) + (1|Year)`
- Model selection via likelihood ratio tests and AIC/BIC comparison
- Traits: Yield (kg), Max Height (m), Average Height (m), Canopy Area (m²), Canopy Volume (m³)

### 2. Population Structure Analysis (`02_DAPC_population.Rmd`)
- **Data filtering**: Remove SNPs with ≥20% missing data; PIC > 0.4 filter for STRUCTURE comparability
- **PCA**: Principal Component Analysis on genlight object from ~8K SNP data
- **DAPC**: K-means clustering (K=4), optimized PC retention (n=5), 3 discriminant functions
- **STRUCTURE**: K=3 analysis (from external STRUCTURE software)
- Export population covariates (PCs, DAPC membership probabilities, Q-matrices) for GWAS

### 3. GWAS Analysis (`03_GWAS_analysis.Rmd`)
- **Software**: GWASpoly (designed for autopolyploid species)
- **Models**: Additive, General, 1-dom-alt, 1-dom-ref, 2-dom-alt, 2-dom-ref
- **Population correction**: Run separately with PCA, DAPC, and STRUCTURE covariates
- **Significance**: Bonferroni correction (α = 0.05)
- **Outputs**: Manhattan plots, QQ plots, SNP effect tables, QTL boxplots
- **Key finding**: 6 significant SNPs for Yield on chromosomes 6 and 7 (consistent across PCA/DAPC/STRUCTURE)

---

## 🖥️ Interactive Dashboard

An R Shiny dashboard (`R/app.R`) provides interactive exploration of all results:

- **Project Overview** with pipeline diagram
- **Phenotype Explorer**: Distribution plots and trait correlations
- **Population Structure**: PCA scatter, DAPC clusters, membership probability bars
- **GWAS Results**: Interactive Manhattan plots, QQ plots with model/method selectors
- **Significant SNPs**: Filterable tables and QTL boxplots

### Run the Dashboard
```r
# Install dependencies
install.packages(c("shiny", "shinydashboard", "plotly", "DT", "ggplot2", "dplyr", "tidyr"))

# Launch
shiny::runApp("R/app.R")
```

---

## 📦 Dependencies

| Package | Purpose |
|---------|---------|
| `GWASpoly` | Tetraploid GWAS analysis |
| `adegenet` | PCA, DAPC, genlight objects |
| `lme4` | Mixed-effects models for BLUEs |
| `tidyverse` | Data manipulation & visualization |
| `shiny` / `shinydashboard` | Interactive dashboard |
| `plotly` | Interactive plots |
| `DT` | Interactive tables |

---

## 📊 Key Results

| Trait | Pop. Structure | Significant SNPs | Chromosomes |
|-------|---------------|-------------------|-------------|
| Yield | PCA | 6 | Chr 6, Chr 7 |
| Yield | DAPC | 6 | Chr 6, Chr 7 |
| Yield | STRUCTURE | 6 | Chr 6, Chr 7 |

Significant SNPs were consistently identified across all three population structure correction methods, supporting the robustness of the associations.

---

## 📖 References

- Sharma, S.K. et al. (2018). *Linkage Disequilibrium and Evaluation of Genome-Wide Association Mapping Models in Tetraploid Potato.* G3, 8(10), 3185-3202.
- Thia, J.A. (2023). *Guidelines for standardizing the application of discriminant analysis of principal components to genotype data.* Molecular Ecology Resources, 23(3), 523-538.
- Jombart, T. (2008). *adegenet: a R package for the multivariate analysis of genetic markers.* Bioinformatics, 24(11), 1403-5.
- Bates, D. et al. (2015). *Fitting Linear Mixed-Effects Models Using lme4.* Journal of Statistical Software, 67(1), 1-48.

---

## 👤 Authors

**Vedant Kulkarni**  
**Atharv Yeole**
MS Bioinformatics — Northeastern University  
Project Date: 2025

---

## 📄 License

This project is licensed under the MIT License — see the [LICENSE](LICENSE) file for details.

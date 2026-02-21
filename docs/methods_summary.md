# Methods Summary

## Study Design
- **Species**: Tetraploid potato (*Solanum tuberosum*), ploidy = 4
- **Panel**: 282 diverse potato varieties
- **Genotyping**: Illumina Infinium 8K SNP array (~8,000 markers)
- **Phenotyping**: Field trials 2016-2018, Nafferton Farm, Newcastle University
- **Systems**: Organic (Org) and Conventional (Conv), 2 replicates each

## Traits of Interest
| Trait | Description | Years Measured |
|-------|-------------|----------------|
| Yield_Kg | Yield in kilograms | 2016, 2017, 2018 |
| Max_Max_height_m | Maximum recorded plant height | 2017, 2018 |
| Max_Ave_height_m | Maximum average height | 2017, 2018 |
| Max_area_plant_m2 | Maximum canopy ground area | 2017, 2018 |
| Max_volume_plant_m3 | Maximum canopy volume | 2017, 2018 |

## Analysis Pipeline

### Step 1: Genotype QC
- Remove SNPs with ≥20% missing data (following Sharma et al., 2018)
- PIC > 0.4 filter for STRUCTURE/DAPC comparison

### Step 2: BLUEs Calculation
- Mixed-effects model: `Trait ~ Genotype + (1|System) + (1|Year)`
- Model validated via LRT, AIC, BIC
- lme4 package with REML estimation
- NA imputation via same-variety replicate values

### Step 3: Population Structure
- **PCA**: glPca() from adegenet; 5 PCs retained
- **DAPC**: K-means (K=4), 5 PCs, 3 discriminant functions; optimized via a-score
- **STRUCTURE**: K=3 (external software); Q-matrix imported

### Step 4: GWASpoly GWAS
- 6 genetic models: additive, general, 1-dom-alt, 1-dom-ref, 2-dom-alt, 2-dom-ref
- 3 population structure corrections: PCA, DAPC, STRUCTURE
- Bonferroni correction (α = 0.05)
- Kinship (K) matrix computed internally

## Key Findings
- 6 significant SNPs for Yield on chromosomes 6 and 7
- Consistent results across all three population structure methods
- General model showed strongest associations in DAPC-corrected analysis

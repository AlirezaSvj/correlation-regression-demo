# It's Complicated: Correlation, Partial Correlation and Regression

Reproducible teaching examples in R accompanying the Statistics for Brain and Cognitive Sciences presentation, MSc Cognitive Neuroscience and Clinical Neuropsychology, University of Padua.

The example follows three synthetic variables — coffee consumption, stress and workload — to show how a marginal association can disappear after linear adjustment.

## Files

| File | Description |
|---|---|
| [Correlation_demo.csv](Correlation_demo.csv) | 64 synthetic observations of three standardized variables |
| [Correlation_demo.R](Correlation_demo.R) | Commented R analysis, numerical checks and scatterplots |

## Quick start

Download the files using **Code → Download ZIP**, extract the archive, and open the folder in RStudio. Set that folder as your working directory.

```r
source("Correlation_demo.R")
```

Only base R is required. Alternatively, run `Rscript Correlation_demo.R` from the repository folder.

## Variables

| Column | Meaning |
|---|---|
| x | Coffee consumption (standardized, arbitrary units) |
| y | Stress (standardized, arbitrary units) |
| z | Workload (standardized, arbitrary units) |

All 64 rows are synthetic. No real participants or personal data are represented.

## Expected results

| Quantity | Value |
|---|---:|
| Pearson r(x, y) | 0.30 |
| Pearson r(x, z) | 0.60 |
| Pearson r(y, z) | 0.50 |
| Partial Pearson r(x, y given z) | 0 |
| Coffee-only regression slope | 0.30 |
| Coffee-only R² | 0.09 |
| Workload-only slope | 0.50 |
| Workload-only R² | 0.25 |
| Multiple regression intercept | 0 |
| Multiple regression coffee slope | 0 |
| Multiple regression workload slope | 0.50 |
| Multiple regression R² | 0.25 |
| Incremental R² from adding coffee to workload | 0 |
| Nested F(1, 61), p | 0, 1 |

Values are exact by construction, up to floating-point rounding. Rank correlations need not equal Pearson correlations.

## Core R examples

```r
d <- read.csv("Correlation_demo.csv")
with(d, cor(x, y))
with(d, cor(residuals(lm(x ~ z)), residuals(lm(y ~ z))))

m0 <- lm(y ~ z, data = d)
m1 <- lm(y ~ x + z, data = d)
summary(m1)
anova(m0, m1)
```

## Provenance and limitations

This CSV is a reconstructed, mathematically equivalent version of the original presentation's synthetic example; the original raw rows were unavailable. Individual plotted observations may differ from the slides, while their stated Pearson correlations, residual variances, regression coefficients and R² values agree.

Construction: centered Gaussian draws, QR orthogonalization and sample standardization, with NumPy seed 20261214. Let z, u and v be mutually orthogonal standardized vectors; then x = 0.60 z + 0.80 u and y = 0.50 z + sqrt(0.75) v.

The exported CSV was independently verified numerically. The R script was reviewed but not executed in R in the preparation environment; it includes numerical assertions for users to run.

These examples demonstrate statistical algebra, not empirical findings or causal relationships.

# It's Complicated
### Correlation, Partial Correlation and Regression Models

**Alireza Svj** · University of Padua  
MSc Cognitive Neuroscience and Clinical Neuropsychology  
Statistics for Brain and Cognitive Sciences

I prepared this repository as a practical companion to my statistics presentation. Using a synthetic example involving coffee consumption, stress and workload, it explores how the relationship between two variables changes when a third variable enters the model.

## Getting started

Download the repository using **Code → Download ZIP**, extract the files, and open the folder in RStudio. Set the folder as your working directory and run:

```r
source("Correlation_demo.R")
```

Everything runs in base R. No additional packages are required.

## Materials

| File | Description |
|---|---|
| [Correlation_demo.csv](Correlation_demo.csv) | Synthetic dataset with 64 observations |
| [Correlation_demo.R](Correlation_demo.R) | Commented R examples, model comparisons, numerical checks and scatterplots |

## The love triangle

The dataset contains three standardized variables:

| Variable | Description |
|---|---|
| `x` | Coffee consumption |
| `y` | Stress |
| `z` | Workload |

The sample correlation matrix is:

| | Coffee | Stress | Workload |
|---|---:|---:|---:|
| Coffee | 1 | .30 | .60 |
| Stress | .30 | 1 | .50 |
| Workload | .60 | .50 | 1 |

### From correlation to partial correlation

```r
d <- read.csv("Correlation_demo.csv")

with(d, cor(x, y))

with(d, {
  ex <- residuals(lm(x ~ z))
  ey <- residuals(lm(y ~ z))
  cor(ex, ey)
})
```

The marginal correlation between coffee and stress is **0.30**. After controlling linearly for workload, the partial correlation is **0**.

### Does adding coffee improve the model?

```r
m0 <- lm(y ~ z, data = d)
m1 <- lm(y ~ x + z, data = d)

summary(m1)
anova(m0, m1)
```

| Model | R² |
|---|---:|
| Coffee only | .09 |
| Workload only | .25 |
| Coffee + workload | .25 |

In the multiple regression model, the standardized coffee coefficient is 0 and the workload coefficient is .50. Adding coffee produces no incremental explained variance.

## What's included in the script?

- Pearson, Spearman and Kendall correlations
- Partial correlation using residuals and the correlation formula
- Simple and multiple linear regression
- Nested-model comparison, R² and adjusted R²
- Partial correlations from the precision matrix
- Raw and residualized scatterplots

## Dataset construction

The data are entirely synthetic and were designed to reproduce the numerical results of the presentation. Three centered, orthogonal vectors with unit sample variance are combined as follows:

```text
x = 0.60z + 0.80u
y = 0.50z + sqrt(0.75)v
```

The target correlations and regression coefficients hold up to floating-point precision. Individual scatterplot points may differ from the presentation illustrations. This is a teaching example, not an empirical study or a demonstration of causality.

---

**Bonus loot unlocked:** a healthy distrust of spurious correlations.

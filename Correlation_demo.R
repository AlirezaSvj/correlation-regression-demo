# It's Complicated — reproducible correlation and regression demonstration
# Put this script and Correlation_demo.csv in the same working directory.
# Base R only; the CSV is synthetic, not participant data.

d <- read.csv("Correlation_demo.csv")
x <- d$x # standardized coffee consumption (arbitrary units)
y <- d$y # standardized stress
z <- d$z # standardized workload
stopifnot(nrow(d) == 64L, all(complete.cases(d)))

# 1. Correlation: three different coefficients
cor(d[c("x", "y", "z")])
cor(x, y, method = "pearson")
cor(x, y, method = "spearman")
cor(x, y, method = "kendall")

# 2. Partial Pearson correlation: adjust both variables for workload
ex <- residuals(lm(x ~ z))
ey <- residuals(lm(y ~ z))
partial_r <- cor(ex, ey)
print(partial_r)
# Equivalent correlation formula:
rxy <- cor(x, y); rxz <- cor(x, z); ryz <- cor(y, z)
print((rxy - rxz * ryz) / sqrt((1 - rxz^2) * (1 - ryz^2)))
# Standardizing BOTH residuals makes the simple regression slope equal to partial r.
print(coef(lm(as.numeric(scale(ey)) ~ as.numeric(scale(ex)))))

# 3. Simple and multiple linear regression (OLS with an intercept)
coffee <- lm(y ~ x)
m0 <- lm(y ~ z)
m1 <- lm(y ~ x + z)
print(summary(coffee))
print(summary(m0))
print(summary(m1))

# 4. Model comparison and incremental explained variance
fits <- list(coffee = coffee, workload = m0, both = m1)
comparison <- t(vapply(fits, function(m) {
  c(R2 = summary(m)$r.squared, adjusted_R2 = summary(m)$adj.r.squared)
}, numeric(2)))
print(comparison)
print(summary(m1)$r.squared - summary(m0)$r.squared)
print(anova(m0, m1))

# 5. Precision matrix and full-order partial correlations
S <- cov(d[c("x", "y", "z")])
Omega <- solve(S)
P <- -Omega / sqrt(outer(diag(Omega), diag(Omega)))
diag(P) <- 1
print(P)

# 6. Verify the constructed numerical example (allow floating-point error)
expected <- matrix(c(1, .30, .60, .30, 1, .50, .60, .50, 1), 3, 3)
stopifnot(max(abs(cor(d[c("x", "y", "z")]) - expected)) < 1e-10,
          abs(partial_r) < 1e-10,
          max(abs(unname(coef(m1)) - c(0, 0, .50))) < 1e-10,
          max(abs(comparison[, "R2"] - c(.09, .25, .25))) < 1e-10)
message("All numerical checks passed.")

# 7. Visualization: same observations before and after adjustment
op <- par(mfrow = c(1, 2))
plot(x, y, pch = 19, col = "#648F7C", xlab = "Coffee (standardized)",
     ylab = "Stress (standardized)", main = "Raw correlation: r = .30")
abline(coffee, col = "#986529", lwd = 2)
plot(ex, ey, pch = 19, col = "#648F7C", xlab = "Coffee residuals",
     ylab = "Stress residuals", main = "Partial correlation: r = 0")
abline(lm(ey ~ ex), col = "#986529", lwd = 2)
par(op)

# Optional regression diagnostics:
# plot(m1)
# The synthetic construction illustrates algebra, not causal relationships.

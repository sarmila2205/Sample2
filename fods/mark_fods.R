marks <- c(72, 68, 75, 80, 65, 70, 78, 74, 69, 71,
           76, 73, 77, 65, 79, 68, 72, 75, 70, 74)

n <- length(marks)
sample_mean <- mean(marks)
sample_sd <- sd(marks)

cat("Sample size:", n, "\n")
cat("Sample mean:", sample_mean, "\n")
cat("Sample SD:", sample_sd, "\n")

mu0 <- 70
alpha <- 0.05

# One-sample t-test
t_result <- t.test(marks, mu = mu0)
print(t_result)

t_stat <- t_result$statistic
t_pval <- t_result$p.value

# One-sample z-test
sigma <- sample_sd
z_stat <- (sample_mean - mu0) / (sigma / sqrt(n))
z_pval <- 2 * (1 - pnorm(abs(z_stat)))

cat("Z statistic:", z_stat, "\n")
cat("Z-test p-value:", z_pval, "\n")

# Compare results
results_table <- data.frame(
  Test = c("t-test", "Z-test"),
  Statistic = c(t_stat, z_stat),
  P_Value = c(t_pval, z_pval)
)

print(results_table)

# Interpretation
if (t_pval < alpha) {
  print("t-test: Reject H0")
} else {
  print("t-test: Fail to reject H0")
}

if (z_pval < alpha) {
  print("Z-test: Reject H0")
} else {
  print("Z-test: Fail to reject H0")
}
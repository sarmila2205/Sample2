# Sample data
data <- data.frame(
  x = c(1, 2, 3, 4, 5, 6, 7, 8, 9, 10),
  y = c(2, 4, 5, 4, 5, 7, 8, 9, 10, 12)
)

# Scatter plot
plot(data$x, data$y,
     main = "Scatter Plot with Regression Line",
     xlab = "X Values",
     ylab = "Y Values",
     pch = 19,
     col = "blue")

# Fit linear regression model
model <- lm(y ~ x, data = data)

# Add regression line
abline(model, col = "red", lwd = 2)

# Display model summary
summary(model)
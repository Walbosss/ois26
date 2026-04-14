
# visualize.R
# Non-trivial data visualization in R

# Load library
library(ggplot2)

# Create sample data
set.seed(123)
data <- data.frame(
  category = rep(c("A", "B", "C"), each = 50),
  value = c(rnorm(50, 5), rnorm(50, 7), rnorm(50, 9))
)

# Create visualization
ggplot(data, aes(x = category, y = value, fill = category)) +
  geom_boxplot(alpha = 0.7) +
  geom_jitter(width = 0.2, alpha = 0.4) +
  labs(
    title = "Distribution des valeurs par catégorie",
    x = "Catégorie",
    y = "Valeur"
  ) +
  theme_minimal()

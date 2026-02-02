data(iris)
library(ggplot2)

# 1) Largest overall (Sepal.Length by Species)
plt <- ggplot(iris, aes(x = Species, y = Sepal.Length)) +
  geom_boxplot() +
  labs(
    title = "Sepal Length by Species",
    x = "Species",
    y = "Sepal Length (cm)"
  )

print(plt)
data(iris)
library(ggplot2)
library(tidyr)

plt <- ggplot(iris, aes(x = Species, y = Petal.Length)) +
  geom_boxplot() +
  labs(
    title = "Variability in Petal Length Across Iris Species",
    x = "Species",
    y = "Petal Length (cm)"
  )

print(plt)
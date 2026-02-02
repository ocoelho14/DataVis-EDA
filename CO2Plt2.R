data(CO2)
library(ggplot2)
library(tidyr)
library(dplyr)

wide <- CO2 |>
  select(Plant, Type, Treatment, conc, uptake) |>
  pivot_wider(names_from = conc, values_from = uptake)

# PCA on uptake columns only exclude Plant/Type/Treatment
X <- wide |>
  select(-Plant, -Type, -Treatment)

pca <- prcomp(X, center = TRUE, scale. = TRUE)

scores <- as.data.frame(pca$x)
scores$Type <- wide$Type
scores$Treatment <- wide$Treatment

plt <- ggplot(scores, aes(x = PC1, y = PC2, color = Type, shape = Treatment)) +
  geom_point(size = 2) +
  labs(
    title = "PCA of CO2 Uptake Profiles by Plant",
    x = "PC1",
    y = "PC2",
    color = "Region",
    shape = "Treatment"
  )

print(plt)
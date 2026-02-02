data(iris)
library(ggplot2)

# PCA on numeric columns only
pca <- prcomp(iris[, 1:4], center = TRUE, scale. = TRUE)
scores <- as.data.frame(pca$x)
scores$Species <- iris$Species

plt <- ggplot(scores, aes(x = PC1, y = PC2, color = Species)) +
  geom_point() +
  labs(
    title = "PCA of Iris Measurements (PC1 vs PC2)",
    x = "PC1",
    y = "PC2"
  )

print(plt)
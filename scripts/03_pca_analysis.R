# Script: 03_pca_analysis.R
# Purpose: Perform PCA to visualize sample clustering

# Load required package 
library(ggplot2)

# Ensure expression matrix columns match metadata rows
stopifnot(all(colnames(expr) == rownames(meta)))

# Select most variable genes (top 2000) to reduce noise and computation
gene_var <- apply(expr, 1, var)
top_genes <- names(sort(gene_var, decreasing = TRUE))[1:2000]

# Subset expression matrix to most variable genes
expr_top <- expr[top_genes, ]

# Transpose matrix so rows = samples and columns = genes
x <- t(expr_top)

# Perform PCA
pca <- prcomp(x, center = TRUE, scale. = TRUE)

# Extract PCA scores (principal component coordinates for each sample)
scores <- as.data.frame(pca$x)
scores$sample <- rownames(scores)

# Add sample group information (tumor vs normal)
scores$group <- meta[rownames(scores), "condition"]

# Calculate percentage of variance explained by each principal component
var_exp <- (pca$sdev^2) / sum(pca$sdev^2)

# Create PCA plot
pca_plot <- ggplot(scores, aes(PC1, PC2, shape = group)) +
  geom_point(size = 3) +
  labs(
    x = paste0("PC1 (", round(100 * var_exp[1], 1), "%)"),
    y = paste0("PC2 (", round(100 * var_exp[2], 1), "%)")
  ) +
  theme_minimal() +
  theme(
    panel.background = element_rect(fill = "white"),
    plot.background = element_rect(fill = "white")
  )

# Save PCA plot
ggsave("data/PCA_plot.png", pca_plot, width = 6, height = 5, bg = "white")



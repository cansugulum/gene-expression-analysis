# Script: 05_heatmap_top_genes.R
# Purpose: Visualize expression patterns of the top differentially expressed genes
# using a clustered heatmap

# Load required packages
library(pheatmap)
library(dplyr)

# Select top 50 most significant genes 
top_genes <- results %>%
  filter(adj.P.Val < 0.05) %>% 
  arrange(adj.P.Val) %>% 
  head(50)

# Extract gene names 
gene_list <- rownames(top_genes)

# Subset expression matrix for selected genes 
heatmap_matrix <- expr[gene_list, ]

# Create annotation for samples (tumor vs normal)
annotation_col <- data.frame(
  condition = meta[colnames(heatmap_matrix), "condition"]
)

rownames(annotation_col) <- colnames(heatmap_matrix)

# Generate and save heatmap
pheatmap(
  heatmap_matrix,
  scale = "row",
  annotation_col = annotation_col,
  show_rownames = FALSE,
  clustering_method = "complete",
  fontsize_col = 10,
  filename = "heatmap_top_genes.png",
  width = 8,
  height = 6
)
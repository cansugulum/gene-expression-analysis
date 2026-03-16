# Script: 04_volcano_plot.R
# Purpose: Visualize differential gene expression results using a volcano plot
# and extract the most significantly upregulated and downregulated genes

# Load required package
library(ggplot2)
library(dplyr)

# Prepare data for volcano plot
volcano_df <- results %>% 
  mutate(log10_padj = -log10(adj.P.Val)) %>% 
  mutate(significance = case_when(
    adj.P.Val < 0.05 & logFC > 1 ~ "Upregulated",
    adj.P.Val < 0.05 & logFC < -1 ~ "Downregulated",
    TRUE ~ "Not significant"
  ))

# Create volcano plot
volcano_plot <- ggplot(volcano_df, aes(x = logFC, y = log10_padj, color = significance)) +
  geom_point(alpha = 0.7, size = 2) +
  
  # Add significance threshold lines
  geom_hline(yintercept = -log10(0.05), linetype = "dashed", color = "grey40") +
  geom_vline(xintercept = c(-1, 1), linetype = "dashed", color = "grey40") +
  
  # Set colors for gene categories
  scale_color_manual(values = c(
    "Upregulated" = "red",
    "Downregulated" = "blue",
    "Not significant" = "grey70"
  )) +
  
  # Labels
  labs(
    title = "Volcano plot of differential gene expression",
    x = "log2 Fold Change",
    y = "-log10 Adjusted p-value",
    color = "Significance"
  ) +
  
  theme_minimal() +
  theme(
    panel.background = element_rect(fill = "white"),
    plot.background = element_rect(fill = "white")
  )

# Save volcano plot
ggsave("volcano_plot.png", volcano_plot, width = 6, height = 5, dpi = 300, bg = "white")

# Extract top regulated genes
top_upregulated <- results %>% 
  filter(adj.P.Val < 0.05, logFC > 1) %>% 
  arrange(desc(logFC)) %>% 
  head(10)
top_upregulated
# Extract top downregulated genes
top_downregulated <- results %>% 
  filter(adj.P.Val < 0.05, logFC < -1) %>% 
  arrange(logFC) %>% 
  head(10)

# Save lists of significantly upregulated and downregulated genes
write.csv(top_upregulated, "top_upregulated_genes.csv")
write.csv(top_downregulated, "top_downregulated_genes.csv")

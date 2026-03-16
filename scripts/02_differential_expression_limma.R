# Script: 02_differential_expression_limma.R
# Purpose: Perform differential gene expression analysis using limma

# Load required package
library(limma)

# Convert condition to factor for differential expression analysis
meta$condition <- factor(meta$condition)

# Create design matrix for tumor vs normal comparison
design <- model.matrix(~ condition, data = meta)

# Fit linear model to expression data
fit <- lmFit(expr, design)

# Apply empirical Bayes moderation to improve variance estimates
fit <- eBayes(fit)

# Extract differential expression results (tumor vs normal)
results <- topTable(fit, coef = "conditiontumor", number = Inf)

# Filter significantly differentially expressed genes
# FDR < 0.05 and at least 2-fold change
sig_results <- results %>%
  filter(adj.P.Val < 0.05 & abs(logFC) > 1)

# Save lists of significantly upregulated and downregulated genes
write.csv(results, "differential_expression_results.csv")
write.csv(sig_results, "significant_genes.csv")

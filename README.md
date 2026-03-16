---
title: "Differential Gene Expression Analysis (GSE70947)"
author: "Cansu Gulum"
date: "2026-03-16"
output: html_document
---

# Differential Gene Expression Analysis (GSE70947)

This project performs a differential gene expression analysis using a public GEO dataset.

The analysis includes:
- Data download and preprocessing
- Differential gene expression analysis using limma
- Principal Component Analysis (PCA)
- Volcano plot visualization
- Heatmap of the most significant genes

## Dataset

Source: NCBI Gene Expression Omnibus (GEO)

Dataset ID: GSE70947

## Analysis Workflow

1. Download and prepare expression data
2. Clean expression matrix and metadata
3. Perform differential expression analysis using limma
4. Identify significant genes
5. Visualize results using PCA, volcano plot and heatmap

## Results

### PCA Plot

This plot shows clustering of tumor and normal samples based on gene expression patterns.

![](figures/PCA_plot.png)

### Volcano Plot

The volcano plot highlights significantly upregulated and downregulated genes.

![](figures/volcano_plot.png)

### Heatmap of Top Differentially Expressed Genes

The heatmap visualizes expression patterns of the top 50 most significant genes.

![](figures/heatmap_top_genes.png)
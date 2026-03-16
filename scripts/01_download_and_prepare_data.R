# Script: 01_download_and_prepare_data.R
# Purpose: Download GEO dataset and prepare expression + metadata for analysis

# Load required packages
library(GEOquery)
library(tidyverse)

# Download GEO dataset
gset <- getGEO("GSE70947", GSEMatrix = TRUE)[[1]]

# Extract expression matrix
expr <- exprs(gset)

# Remove genes with missing values
expr <- expr[complete.cases(expr), ]

# Extract sample metadata
meta <- pData(gset)

# Check the data dimensions
dim(expr)
dim(meta)

# Explore metadata to identify sample condition (tumor vs normal)
colnames(meta)
meta %>% select(contains("characteristics"))

# Check unique values to confirm condition groups
unique(meta$characteristics_ch1.1)

# Create clean condition column (remove "tissue: " prefix)
meta <- meta %>%
  mutate(condition = str_remove(characteristics_ch1.1, "tissue: "))

# Check condition groups
unique(meta$condition)

# Check that sample IDs match between expression matrix and metadata
colnames(expr)[1:10]
meta$geo_accession[1:10]

# Confirm sample order is identical
all(colnames(expr) == meta$geo_accession)

# Save processed expression matrix and metadata
saveRDS(expr, "data/expr_matrix.rds")
saveRDS(meta, "data/sample_metadata.rds")

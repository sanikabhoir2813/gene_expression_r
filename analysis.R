# Mini Project 1: Gene Expression Calculator

# Store gene expression values
gene_expression <- c(12, 18, 25, 30, 22, 16, 35, 28, 20, 24)

# Calculate mean
mean_value <- mean(gene_expression)

# Calculate median
median_value <- median(gene_expression)

# Find minimum and maximum
minimum_value <- min(gene_expression)
maximum_value <- max(gene_expression)

# Calculate standard deviation
sd_value <- sd(gene_expression)

# Print summary
cat("GENE EXPRESSION ANALYSIS\n")
cat("-----------------------\n")
cat("Expression values:", gene_expression, "\n")
cat("Mean:", mean_value, "\n")
cat("Median:", median_value, "\n")
cat("Minimum:", minimum_value, "\n")
cat("Maximum:", maximum_value, "\n")
cat("Standard Deviation:", sd_value, "\n")

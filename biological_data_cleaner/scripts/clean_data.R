# ==========================================
# BIOLOGICAL DATASET CLEANER
# Mini Project 2
# ==========================================

# 1. Set working directory
setwd("C:/python programs/gene_expression_r_github/biological_data_cleaner")

# 2. Import CSV dataset
data <- read.csv("data/genes.csv")

# Display original dataset
print("Original Dataset:")
print(data)

# 3. Identify missing values
print("Missing Values:")
print(is.na(data))

# Count missing values in each column
missing_count <- colSums(is.na(data))
print("Missing values in each column:")
print(missing_count)

# 4. Clean the dataset
# Replace missing numeric values with column mean
data$Expression[is.na(data$Expression)] <-
  mean(data$Expression, na.rm = TRUE)

data$Length[is.na(data$Length)] <-
  mean(data$Length, na.rm = TRUE)

data$GC[is.na(data$GC)] <-
  mean(data$GC, na.rm = TRUE)

# 5. Filter genes
# Select genes with expression greater than 25
filtered_data <- data[data$Expression > 25, ]

print("Filtered Genes:")
print(filtered_data)

# 6. Calculate summary statistics
mean_expression <- mean(data$Expression)
median_expression <- median(data$Expression)
min_expression <- min(data$Expression)
max_expression <- max(data$Expression)
sd_expression <- sd(data$Expression)

cat("Mean Expression:", mean_expression, "\n")
cat("Median Expression:", median_expression, "\n")
cat("Minimum Expression:", min_expression, "\n")
cat("Maximum Expression:", max_expression, "\n")
cat("Standard Deviation:", sd_expression, "\n")

# 7. Export cleaned dataset
write.csv(data, "results/cleaned_genes.csv",
          row.names = FALSE)

# Export filtered dataset
write.csv(filtered_data, "results/filtered_genes.csv",
          row.names = FALSE)

print("Data cleaning completed successfully!")


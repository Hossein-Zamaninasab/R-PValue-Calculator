# ==============================================================================
#           P-Value Calculator from Excel File
# ==============================================================================
#
# Author: Hossein Zamaninasab
# Date: 2025-10-16
# Description: This script reads data from an Excel file, performs an
#              independent t-test between two specified columns, and prints
#              the resulting p-value with a simple interpretation.
#
# ==============================================================================


# --- Step 1: Install and Load Required Packages ---
# The 'readxl' package is needed to read Excel files.
# We check if the package is installed, and if not, we install it.

if (!requireNamespace("readxl", quietly = TRUE)) {
  install.packages("readxl")
}

# Load the package into our R session
library(readxl)


# --- Step 2: Define File and Column Names ---
# User-configurable section. Change these values to match your file.

excel_file_path <- "sample_data.xlsx"
column1_name <- "Control_Group"
column2_name <- "Treatment_Group"


# --- Step 3: Read and Validate the Data ---
# We use a tryCatch block to handle potential errors, like the file not existing.

data <- tryCatch({
  read_excel(excel_file_path)
}, error = function(e) {
  # If an error occurs (e.g., file not found), print a message and stop.
  stop(paste("Error reading the Excel file. Make sure the file '", excel_file_path, "' is in the same directory as the script.", sep=""))
})

# Check if the specified columns exist in the data frame
if (!(column1_name %in% names(data) && column2_name %in% names(data))) {
  stop("One or both specified column names were not found in the Excel file.")
}


# --- Step 4: Perform the Independent T-Test ---
# We extract the two columns as numeric vectors
group1_data <- data[[column1_name]]
group2_data <- data[[column2_name]]

# Perform the t-test
# The t.test() function returns a list of results, including the p-value
test_result <- t.test(group1_data, group2_data)

# Extract the p-value from the results
p_value <- test_result$p.value


# --- Step 5: Print the Results ---
# We print the output in a clean, human-readable format.
# The options(scipen=999) command prevents R from using scientific notation for small numbers.

options(scipen=999) # Disable scientific notation (like 1.23e-05)

cat("=============================================
")
cat("      Statistical Analysis Results
")
cat("=============================================

")
cat("Comparing columns:", column1_name, "vs.", column2_name, "\n")
cat("From file:", excel_file_path, "\n\n")

cat("Calculated P-Value:", p_value, "\n\n")

# Provide a simple interpretation of the p-value
cat("--- Interpretation ---\n")
if (p_value < 0.05) {
  cat("The p-value is less than 0.05, which is typically considered statistically significant.\n")
  cat("This suggests that there is a significant difference between the means of the two groups.\n")
} else {
  cat("The p-value is greater than or equal to 0.05.\n")
  cat("This suggests that there is no statistically significant difference between the means of the two groups.\n")
}

cat("\n=============================================
")

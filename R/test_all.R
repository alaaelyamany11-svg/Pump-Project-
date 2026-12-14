
# ============================================================
# Tanzania Water Pump Functionality Prediction
# Project Test Script
# Tests all project stages 
# ============================================================

cat("\n========================================\n")
cat("PROJECT TESTING STARTED\n")
cat("========================================\n\n")

# Set project working directory
project_dir <- normalizePath("..", winslash = "/", mustWork = FALSE)

if (!dir.exists(file.path(project_dir, "data"))) {
  project_dir <- getwd()
}

# Check project folders
required_folders <- c("data", "R", "plots", "docs")

for (folder in required_folders) {
  if (dir.exists(file.path(project_dir, folder))) {
    cat("[PASS] Folder exists:", folder, "\n")
  } else {
    stop("[FAIL] Missing folder: ", folder)
  }
}

# Check required scripts
script_names <- c(
  "cleaningdata.R",
  "02_eda.R",
  "03_hypothesis.R",
  "04_split.R",
  "05_tree.R",
  "06_naive_bayes.R",
  "07_kmeans.R"
)

for (script in script_names) {
  script_path <- file.path(project_dir, "R", script)
  
  if (file.exists(script_path)) {
    cat("[PASS] Script found:", script, "\n")
  } else {
    stop("[FAIL] Missing script: ", script)
  }
}

# Check datasets
raw_file <- file.path(project_dir, "data", "pump_data.csv")
clean_file <- file.path(project_dir, "data", "pump_clean.csv")

if (file.exists(raw_file)) {
  cat("[PASS] Raw dataset exists\n")
} else {
  stop("[FAIL] Raw dataset not found")
}

# Run cleaning
cat("\n--- TEST 1: DATA CLEANING ---\n")
source(file.path(project_dir, "R", "cleaningdata.R"))

if (!file.exists(clean_file)) {
  stop("[FAIL] Cleaned dataset was not generated")
}

pump <- read.csv(clean_file)

stopifnot(nrow(pump) == 59400)
stopifnot(ncol(pump) == 36)
stopifnot(sum(is.na(pump)) == 0)
stopifnot(!anyDuplicated(pump$id))

cat("[PASS] Cleaned dataset dimensions:", dim(pump), "\n")
cat("[PASS] No missing values or duplicate IDs\n")

# Run EDA
cat("\n--- TEST 2: EDA ---\n")
source(file.path(project_dir, "R", "02_eda.R"))

status_counts <- table(pump$status_group)
print(status_counts)

stopifnot(sum(status_counts) == nrow(pump))
cat("[PASS] EDA status counts verified\n")

# Run hypothesis tests
cat("\n--- TEST 3: HYPOTHESIS TESTING ---\n")
source(file.path(project_dir, "R", "03_hypothesis.R"))

cat("[PASS] Hypothesis testing script executed\n")

# Run train/test split
cat("\n--- TEST 4: TRAIN / TEST SPLIT ---\n")
source(file.path(project_dir, "R", "04_split.R"))

if (!exists("train.data") || !exists("test.data")) {
  stop("[FAIL] Training or testing dataset was not created")
}

stopifnot(nrow(train.data) > 0)
stopifnot(nrow(test.data) > 0)

cat("[PASS] Training rows:", nrow(train.data), "\n")
cat("[PASS] Testing rows:", nrow(test.data), "\n")

# Run Decision Tree (before Naive Bayes, 06 uses the same names testPred and tab)
cat("\n--- TEST 5: DECISION TREE ---\n")
source(file.path(project_dir, "R", "05_tree.R"))
source(file.path(project_dir, "R", "test_tree.R"))

# Run Naive Bayes
cat("\n--- TEST 6: NAIVE BAYES ---\n")
source(file.path(project_dir, "R", "06_naive_bayes.R"))

if (!exists("nb.accuracy")) {
  stop("[FAIL] Naive Bayes accuracy was not generated")
}

stopifnot(is.numeric(nb.accuracy))
stopifnot(nb.accuracy >= 0 && nb.accuracy <= 1)

cat("[PASS] Naive Bayes accuracy:", 
    round(nb.accuracy * 100, 2), "%\n")

# Run K-Means
cat("\n--- TEST 7: K-MEANS ---\n")
source(file.path(project_dir, "R", "07_kmeans.R"))

if (!exists("kc")) {
  stop("[FAIL] K-Means object 'kc' was not created")
}

stopifnot(length(kc$size) == 3)
stopifnot(sum(kc$size) == nrow(pump))

cat("[PASS] Number of clusters:", length(kc$size), "\n")
cat("[PASS] Cluster sizes:", kc$size, "\n")

# Final result
cat("\n========================================\n")
cat("ALL INCLUDED TESTS COMPLETED SUCCESSFULLY\n")
cat("========================================\n")

# Test for the decision tree - Omar
# run 04_split.R and 05_tree.R first (we need test.data, testPred, tab, accuracy)

# 1. kol row fe el test data lazem yeb2a leh prediction
if (length(testPred) == nrow(test.data)) {
  print("PASS: one prediction for every test row")
} else {
  print("FAIL: number of predictions is not the same as test rows")
}

# 2. no missing predictions
if (sum(is.na(testPred)) == 0) {
  print("PASS: no NA in the predictions")
} else {
  print("FAIL: some predictions are NA")
}

# 3. confusion table is 3 x 3 (3 status classes)
if (nrow(tab) == 3 & ncol(tab) == 3) {
  print("PASS: confusion table is 3 x 3")
} else {
  print("FAIL: confusion table is not 3 x 3")
}

# 4. el table lazem yegma3 kol el test rows
if (sum(tab) == nrow(test.data)) {
  print("PASS: confusion table adds up to the test rows")
} else {
  print("FAIL: confusion table does not add up to the test rows")
}

# 5. accuracy must be between 0 and 1
if (accuracy >= 0 & accuracy <= 1) {
  print("PASS: accuracy is between 0 and 1")
} else {
  print("FAIL: accuracy is out of range")
}

# 6. the tree should be better than always guessing the biggest class
biggest <- max(table(test.data$status_group)) / nrow(test.data)
biggest
if (accuracy > biggest) {
  print("PASS: tree is better than guessing the biggest class")
} else {
  print("FAIL: tree is not better than guessing the biggest class")
}

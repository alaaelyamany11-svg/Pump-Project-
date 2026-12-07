# 06_naive_bayes.R  -  Sarah
# Naive Bayes (sections h, i)
# working directory = data folder

library(e1071)

train.data <- read.csv("train_data.csv", stringsAsFactors = TRUE)
test.data  <- read.csv("test_data.csv",  stringsAsFactors = TRUE)

# train the model (Lab 7)
Classifier <- naiveBayes(status_group ~ ., data = train.data)

# class counts the model learned (used for the prior p(class))
Classifier$apriori

# example: p(quantity | class) learned from the training set
Classifier$tables$quantity

# predict the test set
testPred <- predict(Classifier, test.data)

# confusion matrix: rows = predicted, columns = real
tab <- table(testPred, test.data$status_group)
tab

# accuracy = correct decisions / all test pumps (Lab 7)
nb_acc <- sum(diag(tab)) / sum(tab)
nb_acc

# accuracy for each class = correct in the class / real pumps in the class
diag(tab) / colSums(tab)

# ---- comparison with Omar's tree ----
# put Omar's accuracy here from his 05_tree.R output
tree_acc <- NA

acc <- c(nb_acc, tree_acc)
names(acc) <- c("Naive Bayes", "Decision tree")
barplot(acc * 100, ylim = c(0, 100), ylab = "Accuracy (%)",
        main = "Test accuracy of the two models",
        col = c("steelblue", "darkorange"))
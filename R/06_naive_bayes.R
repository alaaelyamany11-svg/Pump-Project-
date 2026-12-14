# Naive Bayes and comparison with the tree

library(e1071)

Classifier <- naiveBayes(status_group ~ ., data = train.data)
testPred <- predict(Classifier, test.data)
tab <- table(testPred, test.data$status_group)
tab

# accuracy = number of correct decisions / total number of test examples
nb.accuracy <- (tab[1,1] + tab[2,2] + tab[3,3]) / sum(tab)
nb.accuracy

# accuracy for each class = correct in the class / real pumps in the class
tab[1,1] / sum(tab[,1])
tab[2,2] / sum(tab[,2])
tab[3,3] / sum(tab[,3])

# compare the two models
if (exists("accuracy")) {
  barplot(c(nb.accuracy, accuracy),
          names.arg = c("Naive Bayes", "Decision tree"),
          ylim = c(0, 1), ylab = "Accuracy",
          main = "Accuracy on the test set")
}
# Naive Bayes and comparison with the tree
library(e1071)

Classifier <- naiveBayes(status_group ~ ., data = train.data)
testPred <- predict(Classifier, test.data)
tab_nb <- table(testPred, test.data$status_group)
tab_nb

# accuracy = number of correct decisions / total number of test examples
nb_accuracy <- (tab_nb[1,1] + tab_nb[2,2] + tab_nb[3,3]) / sum(tab_nb)
nb_accuracy

# accuracy for each class = correct in the class / real pumps in the class
nb_functional <- tab_nb[1,1] / sum(tab_nb[,1])
nb_repair     <- tab_nb[2,2] / sum(tab_nb[,2])
nb_broken     <- tab_nb[3,3] / sum(tab_nb[,3])
nb_functional
nb_repair
nb_broken

tree_class <- c((tab[1,1] + tab[2,2] + tab[3,3]) / sum(tab),
                tab[1,1] / sum(tab[,1]),
                tab[2,2] / sum(tab[,2]),
                tab[3,3] / sum(tab[,3])) * 100

nb_class <- c(nb_accuracy, nb_functional, nb_repair, nb_broken) * 100

barplot(rbind(tree_class, nb_class), beside = TRUE,
        names.arg = c("Total", "Functional", "Needs repair", "Non functional"),
        legend = c("Decision tree", "Naive Bayes"),
        ylim = c(0, 100), main = "Accuracy on the test set (%)")


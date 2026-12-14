# Decision Tree - Omar
# run 04_split.R first to get train.data and test.data

library(party)

pump.tree<-ctree(status_group~pump_age+gps_height+longitude+latitude+population+region+quantity+extraction_type_class+waterpoint_type+source_type+quality_group+payment_type+management_group+public_meeting+permit,data=train.data)
pump.tree

#Plotted Tree
# tree gededa b depth = 3 alashan ne3raf ne3melaha plot 
small.tree<-ctree(status_group~pump_age+gps_height+longitude+latitude+population+region+quantity+extraction_type_class+waterpoint_type+source_type+quality_group+payment_type+management_group+public_meeting+permit,data=train.data,controls=ctree_control(maxdepth=3))
plot(small.tree,type="simple",main="Pump status tree")

testPred<-predict(pump.tree,newdata=test.data)
tab<-table(testPred,test.data$status_group)
tab

# accuracy = number of correct decisions / total number of test examples
accuracy<-(tab[1,1]+tab[2,2]+tab[3,3])/sum(tab)
accuracy

class.accuracy<-diag(tab)/colSums(tab)
class.accuracy

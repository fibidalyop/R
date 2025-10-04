require(tidyverse)
require(class)
require(caTools)
require(e1071)
require(rpart)

data()
data("iris")

splitter <- sample.split(1:nrow(iris),0.8)

itrain <- iris %>% filter(splitter)
itest <- iris %>% filter(!splitter)

knn <- knn(train = itrain[,-5], test = itest[,-5], cl=itrain$Species , k=1) 
summary(knn)
(8+9+11)/(8+9+11+2)
93%

knn5 <- knn(train = itrain[,-c(5:6)], test = itest[,-c(5:6)], cl=itrain$Species , k=5)
summary(knn5)
table(itest$Species, knn5)
(8+9+12)/(8+9+12+1)
96.7%
itest$knn <- knn

table(itest$Species, knn)


svm <- svm(Species~., itrain, type= 'C-classification')
pred.svm <- predict(svm, itest)

table(itest$Species, pred.svm)
(8+9+11)/(8+9+11+2)
93%

dtr <- rpart(Species~., itrain, method = 'class')
pred.dtr <- predict(dtr, itest, type = 'class')

table(itest$Species, pred.dtr)
(8+7+12)/(8+7+12+2+1)
90%
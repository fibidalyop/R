#Ensemble

#Random Forest Classification

require(tidyverse)
require(caTools)
require(NHANES)
#install.packages('randomForest')
require(randomForest)
require(class) #KNN
require(rpart) #Decision Trees
require(e1071) #SVM

data(iris)


dtc <- rpart(Species ~ Petal.Length + Petal.Width + Sepal.Length + Sepal.Width, iris, method = 'class')
svc <- svm(Species ~ Petal.Length + Petal.Width + Sepal.Length + Sepal.Width, iris, type = 'C-classification')
rfc <- randomForest(Species ~ Petal.Length + Petal.Width + Sepal.Length + Sepal.Width, iris, ntree=100)

?randomForest


#Confusion Matrix

table(iris$Species, predict(dtc, type='class')) #96%
table(iris$Species, predict(svc)) #97.33%
table(iris$Species, predict(rfc)) #94.67%

rfreg <- randomForest(Sepal.Length ~ Petal.Length + Species + Sepal.Width + Petal.Width, iris, ntree=25)
cbind(iris, predict(rfreg)%>%round(1))

#install.packages("xgboost")
require(xgboost)

xgc <- xgboost(data=as.matrix(iris[, -5]), label=iris$Species, nrounds=10)
xgpredicted <- predict(xgc, as.matrix(iris[, -5]), type='class') %>% round()
table(iris$Species, xgpredicted) #100%




#regression - equations - SLR, MLR, PR, SVR, DTR
#y = mx + c
#Regressions are great for modelling quantitative outcomes that are continuous.
#SVR - Support vector Regressions predict by creating hyperdimensions.
#DTR - 

#Classification
#Logistic regression - Binary outcomes
#SVC - 
#DTC - 
#KNN - K nearest neighbor


require(tidyverse)
data(iris)


ggplot(iris) + geom_point(aes(x=Petal.Length, y=Sepal.Length, color=Species), size=3)

require(rpart)

dtc <- rpart(Species ~ Petal.Length + Sepal.Length + Petal.Width + Petal.Width, iris, method='class')
dtp = predict(dtc, type='class')

table(iris$Species, dtp)

(50+49+45)/150
#96%

require(e1071)
svc <- svm(Species ~ Petal.Length + Sepal.Length + Petal.Width + Petal.Width, iris, type='C-classification')
svp = predict(svc)

table(iris$Species, svp)
(50+48+48)/150
#97.33%


require(class)

knnc5 = knn(train=iris[, -5], test=iris[, -5], cl=iris$Species, k=5)
table(iris$Species, knnc5)
(50+47+48)/150
#96.67%

knnc7 = knn(train=iris[, -5], test=iris[, -5], cl=iris$Species, k=7)
table(iris$Species, knnc7)
(50+47+49)/150
#97.33%

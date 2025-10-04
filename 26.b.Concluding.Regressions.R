#REGRESSIONS IN MACHINE LEARNING
#===============================================
#Simple Linear Regression -> lm
#Multi Linear Regression -> lm
#Polynomial Regression -> lm
#Support Vector Regression -> svm (e1071)
#Decision Tree Regression -> rpart 

#Required packages
require(tidyverse) 
#install.packages("e1071")
#install.packages("rpart")
require(e1071)
require(rpart)
require(caTools) #for splitting into training and test sets


data(iris)

splitter <- sample.split(1:nrow(iris), 0.8) #creating random splitter

#applying the random splitter
training_set <- iris %>% filter(splitter)
test_set <- iris %>% filter(!splitter)

#create Sepal.Width raised to pewer 2
training_set$Sepal.Width2 <- training_set$Sepal.Width^2
test_set$Sepal.Width2 <- test_set$Sepal.Width^2

slr <- lm(Sepal.Length ~ Petal.Length, training_set)
mlr <- lm(Sepal.Length ~ Petal.Length + Petal.Width + Sepal.Width, training_set)
pr <- lm(Sepal.Length ~ Sepal.Width + Sepal.Width2, training_set)
svr <- svm(Sepal.Length ~ Petal.Length + Petal.Width + Sepal.Width, training_set, type='eps-regression')
dtr <- rpart(Sepal.Length ~ Petal.Length + Petal.Width + Sepal.Width, training_set)

summary(slr)
summary(mlr)
summary(pr)


#create the predicted values for sepal length based on regressors
test_set$slr <- predict(slr, test_set)
test_set$mlr <- predict(mlr, test_set)
test_set$pr <- predict(pr, test_set)
test_set$svr <- predict(svr, test_set)
test_set$dtr <- predict(dtr, test_set)

ggplot(test_set) + 
  geom_point(aes(x=Petal.Length, y=Sepal.Length)) + 
  geom_line(aes(x=Petal.Length, y=slr)) + 
  geom_line(aes(x=Petal.Length, y=mlr), color='red') +  
  geom_line(aes(x=Petal.Length, y=pr), color='blue') +
  geom_line(aes(x=Petal.Length, y=svr), color='purple') 

ggplot(test_set) + 
  geom_point(aes(x=Petal.Length, y=Sepal.Length)) + 
  geom_line(aes(x=Petal.Length, y=mlr), color='red') +  
  geom_line(aes(x=Petal.Length, y=svr), color='purple') + 
  geom_line(aes(x=Petal.Length, y=dtr), color='black') 

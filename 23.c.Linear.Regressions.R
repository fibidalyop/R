require(tidyverse)
require(caTools)

data(iris)

#step 1: split iris dataset into trainig and testing
splitter <- sample.split(1:nrow(iris), 0.8) #creates random sample with split point of 80:20
training_set <- iris %>% filter(splitter) #creates training set
test_set <- iris %>% filter(!splitter)  #creates test set


#step2: build a linear regression model
trainer <- lm(Sepal.Length ~ Petal.Length, training_set)

#step3: check if model works well in predicting
#use the predic function and the trainer model on the test_set
predicted.Sepal.Length <- predict(trainer, test_set)

#step4: bind predicted value to dataset
test_set <- cbind(test_set, predicted.Sepal.Length)

#step5 visualize result
test_set %>% 
  ggplot() + 
  geom_point(aes(x=Petal.Length, y=Sepal.Length), color='blue') + 
  geom_line(aes(x=Petal.Length, y=predicted.Sepal.Length), color='red')

#######################################################################################
#Multi linear regression

#step2: build a linear regression model
trainer2 <- lm(Sepal.Length ~ Petal.Length + Sepal.Width + Petal.Width, training_set)

#step3: check if model works well in predicting
#use the predic function and the trainer model on the test_set
predicted.Sepal.Length.2 <- predict(trainer2, test_set)

#step4: bind predicted value to dataset
test_set <- cbind(test_set, predicted.Sepal.Length.2)

#step5 visualize result
test_set %>% 
  ggplot() + 
  geom_point(aes(x=Petal.Length, y=Sepal.Length), color='blue') + 
  geom_line(aes(x=Petal.Length, y=predicted.Sepal.Length), color='black') + 
  geom_line(aes(x=Petal.Length, y=predicted.Sepal.Length.2), color='red')

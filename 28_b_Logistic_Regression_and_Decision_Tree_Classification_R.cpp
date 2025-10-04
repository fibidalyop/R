#reminder - regression -> SLR, MLR, PR, SVR, DTR
#Classification algorithms
#Logistic Regression

#require packages
require(tidyverse)
#require for sample.split
require(caTools)
#data set
#install.packages("NHANES")
require(NHANES)

#include NHANES
data(NHANESraw)

#create random split points
splitter <- sample.split(1:nrow(NHANESraw), 0.9)

#create trainig and test sets using the splitter
training_set <- NHANESraw %>% filter(splitter)
test_set <- NHANESraw %>% filter(!splitter)

#create a regressor/classifier model
lr <- glm(Diabetes ~ Age + Race1 + Education + BMI + Gender, training_set, family=binomial)

#look at the predictive power of each variable in the model
#summary(lr)

#spaecify type='response' to get the proper prediction for a Logistic regression
test_set$lr <- predict(lr, test_set, type='response') %>% round()

#Confusion matrix
#table(test_set$Diabetes, test_set$lr)
test_set %>% with(table(lr, Diabetes))

(947+14)/(947+14+139+8)
#86.73%

#Logistic regressions are only used to classify binary outcomes

#DTC

require(rpart)

#classifier
dtc <- rpart(Diabetes ~ Age + Race1 + Education + BMI + Gender, training_set, method='class')
test_set$dtc <- predict(dtc, test_set, type='class')
test_set %>% with(table(dtc, Diabetes))
(1777)/(1777+170)
#91.27%


#Classification  - Logistic Regression, 
#Decision Tree Classification
#SVC
#KNN (K Nearest Neighbor)

require(tidyverse)
require(caTools)
require(rpart)
require(e1071)
require(class)
require(NHANES)

data(NHANESraw)
data(iris)

splitter <- sample.split(1:nrow(NHANESraw), 0.9)
ntrain <- NHANESraw %>% filter(splitter)
ntest <- NHANESraw %>% filter(!splitter)

lr <- glm(Diabetes ~ Age + Gender + BMI + Race1, ntrain, family=binomial)
ntest$lr <- predict(lr, ntest, type='response') %>% round()

#confusion matrix for Logistic regression
table(ntest$Diabetes, ntest$lr)
(1617 + 11)/(1617 + 11 + 18 + 155)
#90.04%

dtc <- rpart(Diabetes ~ Age + Gender + BMI + Race1, ntrain, method='class')
ntest$dtc <- predict(dtc, ntest, type='class')

#confusion matrix for decision tree classifier
table(ntest$Diabetes, ntest$dtc)
(1778)/(1778 + 177)
#90.95%

#Support vector requires cleaning to work corrrectly
cntrain <- ntrain %>% select(Age, Gender, Race1, BMI, Diabetes)
cntrain <- cntrain %>% filter(complete.cases(cntrain))

cntest <- ntest %>% select(Age, Gender, Race1, BMI, Diabetes)
cntest <- cntest %>% filter(complete.cases(cntest))

svc <- svm(Diabetes ~ Age + Gender + Race1 + BMI, cntrain, type='C-classification')
cntest$svc <- predict(svc, cntest)

#confusion matrix for support vector classifier
table(cntest$Diabetes, cntest$svc)
(1635)/(1635 + 166)
#90.78%

#################################################################################################

idtc <- rpart(Species ~ Petal.Length + Petal.Width + Sepal.Width + Sepal.Length, iris, method='class')
table(iris$Species, predict(idtc, type='class'))
(50+49+45)/(50+49+45+1+5)
#96%

isvc <- svm(Species ~ Petal.Length + Petal.Width + Sepal.Width + Sepal.Length, iris, type='C-classification')
table(iris$Species, predict(isvc))
(50+48+48)/(50+48+48+2+2)
#97.33%


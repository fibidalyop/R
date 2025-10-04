require(tidyverse)
#install.packages("MASS")
require(MASS)

data(iris)

ldadims <- lda(Species ~ ., iris)
predictors <- predict(ldadims, iris) %>% as.data.frame() %>% dplyr::select(class, x.LD1, x.LD2)

require(e1071)
svc <- svm(class ~ ., predictors, type='C-classification')

table(predictors$class, predict(svc, predictors))


require(caTools)
splitter <- sample.split(1:nrow(iris), 0.8)
training_set <- iris %>% filter(splitter)  
test_set <- iris %>% filter(!splitter)  

traindims <- lda(Species ~ ., training_set)
trainpred <- predict(traindims, training_set) %>% as.data.frame() %>% dplyr::select(class, x.LD1, x.LD2)
trainsv <- svm(class ~ ., trainpred, type='C-classification')


testdims <- lda(Species ~ ., test_set)
testpred <- predict(traindims, test_set) %>% as.data.frame() %>% dplyr::select(class, x.LD1, x.LD2)

table(test_set$Species, predict(trainsv, testpred))

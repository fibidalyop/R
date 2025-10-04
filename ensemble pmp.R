require(randomForest)
require(xgboost)
?randomForest
rfc <-randomForest(Species~., itrain, ntree=2000)
pred.rfc <- predict(rfc, itest)

table(itest$Species, pred.rfc)
(8+9+11)/(8+9+11+2)
93%

?xgboost

xgb <- xgboost(data=as.matrix(itrain[,-5]), 
               label = itrain$Species,nrounds=5)

pred.xgb <- predict(xgb,as.matrix(itest[,-c(5:6)]),
                    type='class')%>% round()

table(itest$Species, pred.xgb)

(8+9+11)/(8+9+11+2)
93%
require(tidyverse)

data(iris)

#Determining how many dimension we want
eigenvectors <- princomp(iris[-5])
plot(eigenvectors, type='line') #we will use 3 eigenvectors

#install.packages("caret")
require(caret)

#creating the principal components
pcaa <- preProcess(iris[-5], method = 'pca', pcaComp=3)
pcaa2 <- predict(pcaa, iris)

#plot PCA using plotly
#install.packages("plotly")
require(plotly)

plot_ly(x=pcaa2$PC1, y=pcaa2$PC2, z=pcaa2$PC3, size=2, color=pcaa2$Species)

require(e1071)
svmr <- svm(Species ~ PC1 + PC2 + PC3, pcaa2, type='C-classification')

table(iris$Species, predict(svmr))
(50+48+47)/150 #96.67%

require(NHANES)
data(NHANESraw)

nhanes <- NHANESraw[, c('Gender', 'Race1', 'BMI', 'HHIncomeMid', 'Poverty', 'HomeRooms', 'HomeOwn')]
nhanes %>% filter(complete.cases(nhanes)) -> nhanes

require(mltools)
nhanes %>% data.table() %>% one_hot() %>% as.data.frame() %>% tibble() -> nhanes2
nhanes2 %>% 
  dplyr::select(BMI, HHIncomeMid, Poverty, HomeRooms, Own=HomeOwn_Own, Rent=HomeOwn_Rent, Female=Gender_female) -> nhanes2

nhanes2 %>% cbind(Race=nhanes$Race1) -> nhanes3

ev <- princomp(nhanes3[-8])
plot(ev, type='line')

rp <- preProcess(nhanes3[-8], method = 'pca', pcaComp = 3)
rp2 <- predict(rp, nhanes3)
plot_ly(x=rp2$PC1, y=rp2$PC2, z=rp2$PC3, size=1, color=rp2$Race)


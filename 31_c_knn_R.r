require(tidyverse)
require(class)
require(NHANES)
require(caTools)

data(NHANESraw)


nhanes <- NHANESraw %>% select(Age, Sex=Gender, Race=Race1, Education, MaritalStatus, HomeOwn)
cnomissing <- complete.cases(nhanes)
nhanes <- nhanes %>% 
  filter(cnomissing) %>% 
  mutate(
    female=as.numeric(Sex=='female'), 
    black=as.numeric(Race=='Black'),
    hispanic=as.numeric(Race=='Hispanic'),
    mexican=as.numeric(Race=='Mexican'),
    white=as.numeric(Race=='White'), 
    primary=as.numeric(Education=='8th Grade'), 
    jss=as.numeric(Education=='9 - 11th Grade'), 
    ss=as.numeric(Education=='High School'), 
    university=as.numeric(Education=='Some College'), 
    single=as.numeric(MaritalStatus=='NeverMarried' | MaritalStatus=='LivePartner'),
    married=as.numeric(MaritalStatus=='Married'),
    separated=as.numeric(MaritalStatus=='Separated' | MaritalStatus=='Divorced')
  ) %>% select(-Sex, -Race, -Education, -MaritalStatus)
    

factor(nhanes$MaritalStatus)


splitter <- sample.split(1:nrow(nhanes), 0.8)
training_set <- nhanes %>% filter(splitter)
test_set <- nhanes %>% filter(!splitter)
            

prediction <- knn(train=training_set[, -2], test=test_set[, -2], cl=training_set$HomeOwn, k=21)

table(test_set$HomeOwn, prediction)
(1051 + 451 + 0)/(1051+302+471+451+39+20) #7

require(tidyverse)
require(NHANES)
data(NHANESraw)

#variable for health -> Good or Bad HealthGen
#Race1, Gender, Age, Education, HHIncome, Poverty, BMI, Pulse,  BPDiaAve, BPSysAve, TotChol, Diabetes, UrineVol1
#PhysActive, SmokeNow, HardDrugs, AlcoholYear

#select predictive variables for an outcome of HealthGen
NHANESraw %>% select(Race1, Gender, Age, Education, Poverty, BMI, BPDiaAve, 
                     BPSysAve, TotChol, Diabetes, UrineVol1, PhysActive, SmokeNow, HardDrugs, AlcoholYear, HealthGen) -> nhanes

#ensure no missings
nhanes %>% filter(complete.cases(nhanes)) -> nhanes2

#rename variables
nhanes2 %>% select(Race=Race1, Sex=Gender, Age, Education, Poverty, BMI, Diastolic=BPDiaAve, 
                     Systolic=BPSysAve, Chilesterol=TotChol, Diabetes, UrineVol=UrineVol1, 
                  PhysActive, Smoking=SmokeNow, Drugs=HardDrugs, Alcohol=AlcoholYear, Condition=HealthGen) -> nhanes3

#create binary outcome
nhanes3 %>% mutate(
  Health = ifelse(
                  Condition %in% c('Excellent', 'Vgood', 'Good'), 
                  'Good', 
                  'Poor'
            )
  ) %>% select(-Condition) -> nhanes4

require(mltools)                  
require(data.table)

nhanes4$Health = factor(nhanes4$Health)
#create dummy variables
nhanes4 %>% data.table() %>% one_hot() %>% data.frame() %>% tibble() -> nhanes5

names(nhanes5)

#keep variables that wre needed 
nhanes5 %>% select(Black=Race_Black, Hispanic=Race_Hispanic, Mexican=Race_Mexican, White=Race_White, 
                   Female=Sex_female, Age, Grade_8 = Education_8th.Grade, HSchool=Education_High.School, College=Education_Some.College, 
                   Grad=Education_College.Grad, 
                   Poverty, BMI, Diastolic, Systolic, Cholesterol=Chilesterol, Diabetes=Diabetes_Yes, UrineVol, PhysActive=PhysActive_Yes, 
                   Smoking=Smoking_Yes, Drugs=Drugs_Yes, 
                   Alcohol, Condition=Health_Good) -> nhanes6

#scale
nhanes6[-22] %>% scale() %>% data.frame() -> nhanes7

nhanes7 <- cbind(nhanes7, nhanes6[22])

require(Hmisc)
summary(nhanes6$Black)
summary(nhanes6$Poverty)
summary(nhanes6$Age)

summary(nhanes7$Black)
summary(nhanes7$Poverty)
summary(nhanes7$Age)

require(caTools)
splitter <- sample.split(1:nrow(nhanes7), 0.8)

training_set <- nhanes7 %>% filter(splitter)
test_set <- nhanes7 %>% filter(!splitter)

#...to be continued

#install.packages("h2o")
require(h2o)

h2o.init(nthreads = -1)

ann <- h2o.deeplearning(
  y='Condition', #outcome
  training_frame = as.h2o(training_set), #predictors
  activation = 'Rectifier', #cost function
  hidden = c(5, 10), #nodes and layers
  epochs = 100, #cycles
  train_samples_per_iteration = -2 #number of samples before reweighting
)

?h2o.deeplearning


pred <- h2o.predict(ann, as.h2o(test_set[-22])) %>% as.vector()

test_pred = ifelse(pred > 0.5, 1, 0)
table(test_set$Condition, test_pred)

#(41+418)/594 = 76.8%

h2o.shutdown()
y
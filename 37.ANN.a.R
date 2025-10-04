require(tidyverse)
require(NHANES)
data(NHANESraw)

#variable for health -> Good or Bad HealthGen
#Race1, Gender, Age, Education, HHIncome, Poverty, BMI, Pulse,  BPDiaAve, BPSysAve, TotChol, Diabetes, UrineVol1
#PhysActive, SmokeNow, HardDrugs, AlcoholYear

NHANESraw %>% select(Race1, Gender, Age, Education, Poverty, BMI, BPDiaAve, 
                     BPSysAve, TotChol, Diabetes, UrineVol1, PhysActive, SmokeNow, HardDrugs, AlcoholYear, HealthGen) -> nhanes

nhanes %>% filter(complete.cases(nhanes)) -> nhanes2

nhanes2 %>% select(Race=Race1, Sex=Gender, Age, Education, Poverty, BMI, Diastolic=BPDiaAve, 
                     Systolic=BPSysAve, Chilesterol=TotChol, Diabetes, UrineVol=UrineVol1, 
                  PhysActive, Smoking=SmokeNow, Drugs=HardDrugs, Alcohol=AlcoholYear, Condition=HealthGen) -> nhanes3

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
nhanes4 %>% data.table() %>% one_hot() %>% data.frame() %>% tibble() -> nhanes5

names(nhanes5)

nhanes5 %>% select(Black=Race_Black, Hispanic=Race_Hispanic, Mexican=Race_Mexican, White=Race_White, 
                   Female=Sex_female, Age, Grade_8 = Education_8th.Grade, HSchool=Education_High.School, College=Education_Some.College, 
                   Grad=Education_College.Grad, 
                   Poverty, BMI, Diastolic, Systolic, Cholesterol=Chilesterol, Diabetes=Diabetes_Yes, UrineVol, PhysActive=PhysActive_Yes, 
                   Smoking=Smoking_Yes, Drugs=Drugs_Yes, 
                   Alcohol, Condition=Health_Good) -> nhanes6

nhanes6 %>% scale() %>% data.frame() -> nhanes7

require(Hmisc)
summary(nhanes6$Black)
summary(nhanes6$Poverty)
summary(nhanes6$Age)

summary(nhanes7$Black)
summary(nhanes7$Poverty)
summary(nhanes7$Age)

require(caTools)
splitter <- sample.split(1:nrow(nhanes6), 0.8)

#...to be continued



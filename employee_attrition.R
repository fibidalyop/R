emp_att <- read.csv("/Users/FIBI TOMA DALYOP/Documents/machine learning intro/employee_attrition.csv")

require(tidyverse)
require(Hmisc)

describe(emp_att)

emp <- emp_att %>% select(Age, Attrition, BusinessTravel, DailyRate, 
              Department, DistanceFromHome,
              EducationField,Gender,
              JobSatisfaction,MonthlyIncome,
              MaritalStatus, NumCompaniesWorked,
              OverTime,SalIncrease=PercentSalaryHike,
              PerformanceRating,RelSat=RelationshipSatisfaction,
              workHrs=StandardHours,YearsAtCompany,
              YearsInCurrentRole,Yslp=YearsSinceLastPromotion)


require(mltools)
require(data.table)

emp$Attrition <- factor(emp$Attrition)
emp$BusinessTravel <- factor(emp$BusinessTravel)
emp$Gender <- factor(emp$Gender)
emp$Department <- factor(emp$Department)
emp$EducationField <- factor(emp$EducationField)
emp$MaritalStatus <- factor(emp$MaritalStatus)
emp$OverTime <- factor(emp$OverTime)

emp1 <- emp %>% data.table() %>% one_hot() %>% 
  data.frame() %>% tibble()

emp1 %>% select(Attrition=Attrition_Yes,Age, Travel_freq=BusinessTravel_Travel_Frequently,
                Travel_rare=BusinessTravel_Travel_Rarely, DailyRate, 
                   Dept_hr=Department_Human.Resources, Dept_rd=Department_Research...Development, 
                DistanceFromHome,
                   Ed_hr=EducationField_Human.Resources, Ed_life=EducationField_Life.Sciences,
                Ed_market=EducationField_Marketing, Ed_med=EducationField_Medical,
                Ed_Tech=EducationField_Technical.Degree, Gender_Female,
                   JobSatisfaction,MonthlyIncome,
                   Single=MaritalStatus_Single, Married=MaritalStatus_Married, NumCompaniesWorked,
                   OverTime_Yes,SalIncrease,
                   PerformanceRating,RelSat,
                   workHrs,YearsAtCompany,
                   YearsInCurrentRole,Yslp) -> emp2
emp2[-1] %>% scale()%>% data.frame() -> emp3

emp4 <- cbind(emp3,emp2[1])

require(caTools)
Splitter <- sample.split(1:nrow(emp4),0.8)
Train <- emp4 %>% filter(Splitter)
Test <- emp4 %>% filter(!Splitter)

require(e1071)
require(rpart)

dtc <- rpart(Attrition~., Train, method='class')
summary(dtc)

att_dtc <- predict(dtc, Test, type='class')

table(Test$Attrition, att_dtc)

?svm
svmc <- svm(Attrition~., Train, type='C-classification')

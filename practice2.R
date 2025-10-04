nhanes = read.csv("/Users/FIBI TOMA DALYOP/Documents/machine learning intro/NHANES.Analysis.Expanded.csv")

#we want all black males above 40 who are married, age, sex, ethnicity reported as race, bmi
nhanes.black <- nhanes %>% select(Sex, Age, Race=Ethnicity, BMI, Marital_Status)%>% filter(Sex =='Male'& Age > 40 & Marital_Status =='Married'& Race =='Non-Hispanic Black')

nhanes.summary <- nhanes %>% group_by(Marital_Status) %>% summarise(count=n(), Av_Age=mean(Age),)
?count

sqldf("
      SELECT 
        Marital_Status, 
        COUNT(Marital_Status) AS Counts, 
        COUNT(Ethnicity) AS BCount,
        AVG(Age) AS Average_Age
      FROM nhanes 
      GROUP BY Marital_Status
") -> nhanes.summary.sql

nhanes.try <- nhanes %>% group_by(Sex) %>% summarise(count=n(), Av_Age=mean(Age),)
nhanes %>% 
  filter(Ethnicity == 'Non-Hispanic Black') %>% 
  filter(Sex == 'Male') %>% 
  group_by(Marital_Status) %>% 
  summarise(Counts=n(), Average_Age=mean(Age))  -> summary.males 

nhanes %>% 
  filter(Ethnicity == 'Non-Hispanic Black') %>% 
  filter(Sex == 'Female') %>% 
  group_by(Marital_Status) %>% 
  summarise(Counts=n(), Average_Age=mean(Age))  -> summary.females 

wide.summary <- summary.males %>% 
  inner_join(summary.females, by='Marital_Status') %>% 
  select(Marital_Status, Male_counts=Counts.x, Average_Age_Males=Average_Age.x , Female_counts=Counts.y, Average_Age_Females=Average_Age.y)


partial.match <- nhanes %>% filter(grepl('College',Education)) %>%
  select(Age, Sex, Education, Ethnicity)%>% filter(Ethnicity=='Non-Hispanic Black')

#tidyverse
#Hmisc - describe which can be plotted
#dplyr - filter, select, arrange, mutate, %>%, group_by and summarize, bind_rows, joins
#tidyr
#lubridate
#stringr


#filter - WHERE in SQL -> filters rows
#select - SELECT in SQL -> filters by columns it also renames
#arrange - ORDER BY in SQL -> sorts
#mutate - creates new column 
#pipe allows for multiple fuctions to be chained

#we want all black males above 40 who are married, age, sex, ethnicity reported as race, bmi

#chaining with the pipe
nhanes %>% 
  filter(Sex == 'Male' & Marital_Status == 'Married' & Age > 40 & Ethnicity == 'Non-Hispanic Black') %>% 
  select(Age, Sex, Race=Ethnicity, BMI, Marital_Status) %>% 
  mutate(half_BMI = BMI/2)

#group by and summarize
nhanes %>% group_by(Marital_Status) %>% summarise(Counts=n(), Average_Age=mean(Age)) -> nhanes.summary
sqldf("
      SELECT 
        Marital_Status, 
        COUNT(Marital_Status) AS Counts, 
        AVG(Age) AS Average_Age
      FROM nhanes 
      GROUP BY Marital_Status
") -> nhanes.summary.sql


nhanes %>% 
  filter(Ethnicity == 'Non-Hispanic Black') %>%
  group_by(Marital_Status) %>% 
  summarise(Counts=n(), Average_Age=mean(Age)) %>% 
  filter(Counts > 100) -> nhanes.summary.black 

sqldf("
      SELECT 
        Marital_Status, 
        COUNT(Marital_Status) AS Counts, 
        AVG(Age) AS Average_Age
      FROM nhanes 
      WHERE Ethnicity = 'Non-Hispanic Black'
      GROUP BY Marital_Status 
        HAVING COUNT(Marital_Status) > 100
") -> nhanes.summary.black.sql

#answering Kenny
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


nhanes %>% 
  filter(Ethnicity == 'Non-Hispanic Black') %>% 
  group_by(Marital_Status, Sex) %>% 
  summarise(Counts=n(), Average_Age=mean(Age))  -> nhanes.summary.black.males.and.females 

summary.males$Sex <- 'Male'

#merge to get longer data
summary.complete <- bind_rows(summary.males, summary.females)
summary.complete <- summary.males %>% bind_rows(summary.females)
summary.complete <- rbind(summary.males, summary.females)

summary.complete.sql <- sqldf("
      SELECT Marital_Status, Counts, Average_Age from `summary.males` 
      UNION 
      SELECT Marital_Status, Counts, Average_Age from `summary.females`
")

#merge to get wider data
#joins are used - inner_join, left_join, right_join, full_join 
#inner join - only merge rows that have correspondig ID in dataset 1 and 2
#full_join - merge all rows disregard ID existing in both sets
#left_join - all records with ID in dataset1 + all records in dataset2 that have corresponding ID in dataset1
#right_join - all records with ID in dataset2 + all records in dataset1 that have corresponding ID in dataset2

wide.summary <- summary.males %>% 
  inner_join(summary.females, by='Marital_Status') %>% 
  select(Marital_Status, Male_counts=Counts.x, Average_Age_Males=Average_Age.x , Female_counts=Counts.y, Average_Age_Females=Average_Age.y)

#searching for partial matches
partial.match.sql <- sqldf("
      SELECT 
        Age, 
        Sex, 
        Education, 
        BMI 
      FROM nhanes 
      WHERE Education LIKE '%college%'
")

partial.match <- nhanes %>% 
  filter(grepl('college', Education)) %>% #case sensitive
  select(Age, Sex, Education, BMI)

partial.match <- nhanes %>% 
  filter(grepl('college', tolower(Education))) %>% #transform to all lower case so no more case sensitive
  select(Age, Sex, Education, BMI)
#Tidyverse treats dataframes as some other construct called tibbles
#Tibbles are basically dataframes
#tibble(nhanes)

#Tidyverse packages
#Hmisc
#dplyr
#tidyr
#lubridate
#readr
#stringr

nhanes <- nhanes[, c('Age','Sex','Ethnicity', 'Adult_Food_Sec', 'BMI','Active_Duty', 'Education', 'Annual_HH_Income', 'Marital_Status')]


#Hmisc - describe
describe(nhanes)
plot(describe(nhanes), which='categorical')

describe(nhanes[, c('Age', 'Sex', 'Ethnicity')])
plot(describe(nhanes[, c('Age', 'Sex', 'Ethnicity')]), which='categorical')

#dplyr
#filter, select, arrange, mutate, group_by and summarize, joins

#filter - filters by rows
nhanes.males <- filter(nhanes, Sex == 'Male' & Ethnicity %in% c('Non-Hispanic Black', 'Non-Hispanic Asian'))
nhanes.males.sql <- sqldf("
                          SELECT * 
                          FROM nhanes 
                          WHERE Sex='Male' 
                            AND Ethnicity IN ('Non-Hispanic Black', 'Non-Hispanic Asian')
                        ")

#select - filters columns (variables)
nhanes.mini <- select(nhanes, Age, Sex, Education, Ethnicity)
nhanes.mini <- select(nhanes, Age, Sex, Education, Race=Ethnicity)
nhanes.mini.sql <- sqldf("SELECT Age, Sex, Education, Ethnicity AS Race FROM nhanes")

#mutate - used in crating new variables
nhanes.mini.2 <- mutate(nhanes.mini, Age_months = Age*12, Gender = ifelse(Sex == 'Male', 'M', 'F'))
nhanes.mini.2.sql <- sqldf("
                           SELECT 
                              Age, 
                              Sex, 
                              Education, 
                              Ethnicity, 
                              (Age*12) AS Age_months, 
                              (CASE Sex WHEN 'Female' THEN 'F' ELSE 'M' END) AS Gender 
                           FROM nhanes ")

#arrange - sorts your data
nhanes.sort <- arrange(nhanes.mini.2, Age)
nhanes.sort <- arrange(nhanes.mini.2, Age, Education, Race)
nhanes.sort <- arrange(nhanes.mini.2, desc(Age))
nhanes.sort.sql <- sqldf("SELECT * FROM `nhanes.mini.2` ORDER BY Age, Education, Race")

#chaining with pipes %>%

nhanes.chained.sql <- sqldf("
SELECT 
    Age, 
    Sex, 
    Education, 
    Ethnicity AS Race, 
    (Age*12) AS Age_months, 
    (CASE Sex WHEN 'Female' THEN 'F' ELSE 'M' END) AS Gender 
  FROM nhanes 
WHERE Sex='Male' 
AND Ethnicity IN ('Non-Hispanic Black', 'Non-Hispanic Asian')
ORDER BY Age, Education, Race
")

#assignment operator arrow works in both directions
a <- 3
5 -> b


nhanes %>% 
  select(Age, Sex, Education, Race=Ethnicity) %>% 
  filter(Sex == 'Male' & Race %in% c('Non-Hispanic Black', 'Non-Hispanic Asian')) %>% 
  mutate(Age_months = Age*12, Gender = ifelse(Sex == 'Male', 'M', 'F')) %>% 
  arrange(Age, Education, Race) -> nhanes.chained
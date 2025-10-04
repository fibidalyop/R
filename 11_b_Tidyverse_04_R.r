#tidyverse
#Hmisc
#dplyr - select, filter, arrange, mutate, bind_rows, %>%, joins
#lubridate


nhanes$seqn <- 1:nrow(nhanes)


nhanes.top <- nhanes[1:100, ] %>% select(SEQN=seqn, Age, Sex, Race=Ethnicity, Marital_Status, BMI)
nhanes.bottom <- nhanes[101:200, ] %>% select(SEQN=seqn, Age, Sex, Race=Ethnicity, Marital_Status, Adult_Food_Sec)

nhanes.top.bottom <- nhanes.top %>% bind_rows(nhanes.bottom)


#converts dataframe to tibble
#nhanes <- tibble(nhanes)

nhanes.first <- sample_n(nhanes, 1000) %>% select(seqn, Age, Sex, Ethnicity)
nhanes.second <- sample_n(nhanes, 1000) %>% select(seqn, Sex, BMI, Adult_Food_Sec)

#joins on matching variable irrespective of matching variable existing in both data sets
nhanes.full <- full_join(nhanes.first, nhanes.second, by = "seqn") 
#joins only rows with matching variable in both data sets
nhanes.inner <- inner_join(nhanes.first, nhanes.second, by = "seqn") 
#uses first variable as basis for joining
nhanes.left <- left_join(nhanes.first, nhanes.second, by = "seqn") 
#uses second variable as basis for joining
nhanes.right <- right_join(nhanes.first, nhanes.second, by = "seqn") 

sqldf("SELECT *  
FROM first AS f 
LEFT JOIN second AS s ON f.SEQN=s.SEQN")

#matching on more than one variable
nhanes.inner.multiple <- inner_join(nhanes.first, nhanes.second, by = c("seqn", "Sex")) 

#create dummy longitudinal data
dummy.data.long <- data.frame(
  id = c(1:4, 1:4, 1:4),
  firstname = c(rep(c('Rukevwe', 'Yunusa', 'Seyifunmi', 'Okoye'), 3)), 
  group=c(rep('january', 4), rep('february', 4), rep('march', 4)), 
  salary = rnorm(12, 100000, 65000) 
)

dummy.data.long %>% pivot_wider(names_from=group, values_from=salary) -> dummy_data.wide

dummy_data.wide %>% pivot_longer(names_to="Month", values_to="Salary", -c(firstname, id))



#Bivariate analayses
#Binary (sub set of Qualitative with 2 levels), 
  #Categorical(inclusive of Nominal and Ordinal and subset of Qualitative)
#Continuous (subset of quantitative)
#Discrete AKA count fits under continuous most times but may also fit under categorical

#Binary vs Binary
#Binary vs Categorical
#Binary vs Continuous
#Categorical vs Categorical
#Categorical vs Continuous
#Continuous vs Continuous

#Recap on univraiate
#Binary and Categorical - Frequencies and proportion (barplots)
#Continuous - Mean, and SD if normally distributed else you are interested in 
#Median and IQR (Histograms and Boxplots)

require(Hmisc)
require(tidyverse)

NHANES %>% 
  select(Gender, Diabetes) %>% 
  describe()

#Binary vs Binary - 2 way tables, 2 by 2 tables, cross tables
table(NHANES$Gender, NHANES$Diabetes) %>% prop.table() * 100
table(NHANES$Gender, NHANES$Diabetes, useNA='ifany') #if you want to see the distribution of missings

#Binary vs Categorical is treated same way as Binary vs Binary
table(NHANES$Gender, NHANES$Race1, row.names=c("Gender", 'Race1'))*****does not work
table(NHANES$Race1, NHANES$Gender) %>% prop.table()*100

#categorical vs Categorical
table(NHANES$Race1, NHANES$Education) %>% prop.table() * 100


#Binary vs Continuous
NHANES %>% 
  select(Gender) %>% 
  table()

NHANES$Age %>% mean()
NHANES$Age %>% sd()

NHANES %>% 
  group_by(Gender) %>% 
  summarize(MeanAge=mean(Age), SDAge=sd(Age))

#Categorical vs Continuous is treated same as binary vs Continuous

NHANES %>% 
  group_by(Race1) %>% 
  summarize(MeanAge=mean(Age), SDAge=sd(Age))

#Continuous vs Continuous
#Correlation -1 to +1 where 
#-1 = perfect negative correlation, 
#+1 = perfect positive correlation, 
#0 = no correlation
NHANES %>% 
  select(Age, Weight) %>% 
  filter(!is.na(Weight)) %>%
  #filter(Age > 60) %>%
  cor()

#Graphing

#Binary vs Binary
NHANES %>% 
  ggplot() + geom_bar(aes(x=Gender, fill=Diabetes), position='dodge')

#Binary vs Categotical
NHANES %>% 
  ggplot() + geom_bar(aes(x=Race1, fill=Gender), position='dodge')

#Categorical vs Categorical
NHANES %>% 
  ggplot() + geom_bar(aes(x=Race1, fill=Education), position='dodge')


#Binary vs Continuous
NHANES %>% 
  ggplot() + geom_boxplot(aes(x=Age, fill=Gender))

NHANES %>% 
  ggplot() + geom_boxplot(aes(x=Age, fill=Diabetes))

#Categorical vs Continuous
NHANES %>% 
  ggplot() + geom_boxplot(aes(y=Age, fill=Race1))

#Continuous vs Continuous
#scatterplot
NHANES %>% 
  ggplot() + geom_point(aes(x=Age, y=Weight))

#Hypothesis / Significance testing
#*Recommended data packages - NHANES and Gapminder 

#Univariate
#Binary
#Categorical
####Frequencies and Proportions
#Continuous
####Mean(SD) or Median(IQR)

#Bivariate
#Binary vs Binary or Binary vs Categorical or Categorical vs Categorical
####2 way table
#Bianary vs Continuous or Categorical vs Continuous
#### Continuos measures at levels of the Binary or Categorical
#Continuous vs Continuous
#### Correlation

NHANES$Education %>% fct_recode(primary='8th Grade', jss='9 - 11th Grade', ss='High School', polytechnic='Some College', uni='College Grad') -> NHANES$Education
NHANES$Race1 %>% fct_recode(hausa='Black', igbo='Hispanic', yoruba='Mexican', birom='White', tiv='Other') -> NHANES$Tribe

#ChiSquared Test (Binary, Categorical or cross comparison)
chisq.test(table(NHANES$Tribe))

#Have a hypothesis
#Determine what your null hypothesis is
NHANES %>% select(Tribe) %>% table() %>% chisq.test()
NHANES %>% select(Gender) %>% table() %>% chisq.test()



fruits <- c('pawpaw', 'berries', 'berries', 'banana', 'banana', 'banana', 'banana', 'banana', 'banana', 'apple', 'apple', 'apple', 'apple', 'apple', 'apple', 'apple', 'guava', 'guava', 'guava', 'guava', 'guava', 'guava', 'orange', 'orange', 'orange', 'orange', 'orange', 'orange', 'orange', 'mango', 'mango', 'mango', 'mango', 'mango')
table(fruits) %>% chisq.test()

#0.05 or 5% - Significance level or alpha level

#Bin-vs-Bin or Bin-vs-Cat or Cat-vs-Cat
table(NHANES$Gender, NHANES$Tribe) %>% chisq.test()


#Continuous T-Tests
mean(NHANES$Age)
NHANES %>% select(Age) %>% with(mean(Age))
t.test(NHANES$Age, mu=36.5)

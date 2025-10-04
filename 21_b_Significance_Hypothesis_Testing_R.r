#Statistical Inference
#Hypothesis - disprove a null hypothesis

require(tidyverse)
nhanes <- NHANESraw%>%tibble()

#Goodness of fit test
table(nhanes$Gender) %>% chisq.test()
table(nhanes$Gender) %>% prop.table()


#ttest - single sample
t.test(nhanes$Age, mu=32)

nhanes %>% select(Race1) %>% table() %>% prop.table() * 100
nhanes %>% select(Race1) %>% table() %>% chisq.test()

#qual vs qual
#chisquared test
table(nhanes$Gender, nhanes$Race1) %>% prop.table() * 100
table(nhanes$Gender, nhanes$Race1) %>% chisq.test()

#binary vs continuous
#2 sample t-test, paired t-test
t.test(Age ~ Gender, nhanes)

#categorical vs continuous
#Analysis of Variance (ANOVA)
aov(Age ~ Race1, nhanes) %>% summary()
nhanes %>% group_by(Race1) %>% summarize(sd_age=sd(Age, na.rm=T))

#continuous vs continuous
#linear regression
lm(Age ~ Weight, nhanes) %>% summary()

#Age = Weight*0.480 + 1.889 
#maps nicely to y=mx+c


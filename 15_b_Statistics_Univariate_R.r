#Statistics of Datascience
#Data types = Quantitative and Qualitative
#Quantitative = Continuous and Discrete
#Qualitative = Categorical and Binary
#Categorical = Nominal and Ordinal

#Categorical, Binary and Continuous

#Single varibales AKA Univariate
#################################
#Binary
#Categorical
#Continuous

#2 variables ie how variables may be associated AKA Bivriate
#############################################################
#Binary vs Binary
#Binary vs Categorical
#Binary vs Continuous
#Categorical vs Categorical
#Categorical vs Continuous
#Continuous vs Continuous

#Variables = columns
#Observation = rows

#variables = Data type


describe(nhanes)

#Categorical and Binary univariate analysis
#Frqencies and proportions
#freqencies
table(nhanes$Sex)
table(nhanes$Ethnicity)

#proportions
#freq(proportion%)
table(nhanes$Sex) %>% prop.table() * 100
table(nhanes$Ethnicity) %>% prop.table() * 100


#Continuous
#Mean, SD, Median, IQR (Five number summary)
#Five number summary = Minimum, 1st Quartile, Median, 3rd Quartile and Maximum
#IQR (Interquartile range) = Q3 - Q1 and represents the central 50% of your data

test_data <- c(1, 5, 8, 2, 1, 7, 6, 12, 15)
summary(test_data)
IQR(test_data)
sd(test_data)

summary(nhanes$Age)
IQR(nhanes$Age)
sd(nhanes$Age)

#Report either Mean and Standard Deviation or Median and IQR
#Mean(SD), 
#Median(IQR)
#center and spread of data

#Visualizing univariate data
#Categorical and Binary visualized using barplots
#Continuous using histograms and boxplots

#Categorical or Binary
nhanes %>% 
  ggplot() + geom_bar(aes(x=Sex, fill=Sex))

nhanes %>% 
  ggplot() + geom_bar(aes(x=Ethnicity, fill=Ethnicity))

#Continuous
nhanes %>% 
  ggplot() + geom_histogram(aes(x=Age), color='white')

nhanes %>% 
  ggplot() + geom_boxplot(aes(x=Age))

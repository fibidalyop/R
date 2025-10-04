####TIDYVERSE####

#Qualitative and Quantitative
#Qualitative: Categorical and Binary
#Nominal and Ordinal
#Quantitative: Discrete and Continuous 

#R
#SQL 
#Tidyverse 

#Tidyverse is a bundle of packages
#Hmisc 
#dplyr 
#tidyr
#readr
#lubridate
#stringr
#Hmisc 

#Hmisc

#categorical as synonym for qualitative and character in R
#continuous as synonym for quantitaive and numeric in R

#new dataset you want some kind of descriptive document (codebook or data dictionary) if one exists.
#identify the variables (columns) and the observations (rows)

##Data Exploration
#R
nhanes <- read.csv("/home/ikakke/data/NHANES/data/NHANES.Analysis.Expanded.csv")
names(nhanes) #number of columns (variables)
nrow(nhanes) #number of rows(observations)

str(nhanes) #structure

table(nhanes$Sex)
prop.table(table(nhanes$Sex))

summary(nhanes$Age)
sd(nhanes$Age)

#tidyverse
#install.packages("tidyverse")

describe(nhanes) #describe entire dataset
describe(nhanes[, c('Age', 'Sex', 'm_educ')]) #describe selected variables

nhanes.small <- nhanes[, c('SEQN', 'Age', 'Sex', 'm_educ', 'FBS')]
nhanes.small.complete <- nhanes.small[complete.cases(nhanes.small), ] #filters out complete cases
nhanes.small.incomplete <- nhanes.small[!complete.cases(nhanes.small), ] #filters out incomplete cases

#SQL
#cannot describe variables
#for complete set
#SELECT * FROM nhanes WHERE Age IS NOT NULL AND Sex IS NOT NULL AND .....

##dplyr
#filter, select, arrange, mutate, bind_rows, group_by and summarize, joins

#R
nhanes.black.males.R <- nhanes[nhanes$Sex == 'Male' & nhanes$Ethnicity == 'Non-Hispanic Black', ]

#SQL - limitation need to know SQL
nhanes.black.males.SQL <- sqldf("SELECT * FROM nhanes WHERE Sex='Male' AND Ethnicity='Non-Hispanic Black'")

#tidyverse
nhanes.black.males.tidyverse <- filter(nhanes, Sex=='Male' & Ethnicity=='Non-Hispanic Black' ) 

#filter is equivalent to the WHERE clause of SQL and filters observations

#R 
nhanes.limited.R <- nhanes[, c('Age', 'Sex', 'Ethnicity', 'Education')]

#SQL
nhanes.limited.SQL <- sqldf("SELECT Age, Sex, Ethnicity, Education FROM nhanes")
nhanes.limited.SQL <- sqldf("SELECT Age, Sex, Ethnicity AS Race, Education AS School FROM nhanes") # can rename on the fly

#tidyverse
nhanes.limited.tidyverse <- select(nhanes, Age, Sex, Ethnicity, Education)
nhanes.limited.tidyverse <- select(nhanes, Age, Gender=Sex, Race=Ethnicity, Education)

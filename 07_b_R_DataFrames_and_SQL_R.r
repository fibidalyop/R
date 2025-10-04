######Data Types###########
#Qualitative (character)
#   Categorical (multiple levels)
#      Nominal (Named)
#      Ordinal (has inherent order)
#   Binary (2 levels only)
#Quantitative (Numeric)
#   Continuous - Float
#   Discrete (Count) - Integer

speed = function(distance, time){
  return(distance/time)
}

speed(300, 3)
speed(time=3, distance=300)

?sum
sum(1, 2, 3)
sum(c(2, 5, 6), c(3, 3, 3))

#packages are collections of functions that give R new capabilities

#DataFrames and SQL

#vectors - 1 dimensional and take only 1 data type
ages <- c(1, 4, 2, 6, 10, 12, 32, 14, 76)
fruits <- c('guava', 'guava', 'guava', 'orange', 'orange', 'orange', 'orange', 'orange', 'apple', 'apple', 'apple', 'apple', 'apple', 'apple', 'apple')

#vector functions
length(fruits) #tells how many items in a vector

#numeric functions
sum(ages)
min(ages)
max(ages)
median(ages)
sd(ages)
IQR(ages)

boxplot(ages)

#character
table(fruits)
factor(fruits)

#matrices - 2 dimensional and take only 1 data type
polls <- c(2121, 18712,1271,12182,12162,12162,1212,12125,335,4535,65575,243534,2332,2342,27686,3834)
INEC <- matrix(polls, nrow=4)
rownames(INEC) = c('Lagos', 'FCT', 'Kaduna', 'Rivers')
colnames(INEC) = c('SDP', 'NRC', 'NCNC', 'APP')
INEC['Kaduna', 'NCNC']
barplot(INEC['Kaduna', ])
barplot(INEC[,'NCNC'])


#list are associative collections ie key value pairs
person1 <- list(name='Rinji', sex='Male')
person3 <- list(name='Ryu', sex='Male')
person2 <- list(name='Fibi', sex='Female')
person4 <- list(name='Safiya', sex='Female')

#new vectors
age <- c(22, 24, 26)
fnames <- c('Isaiah', 'Bess', 'Sandra')

#bind vectors of same length with the function cbind
group1 = cbind(fnames, age)

#bind lists of the same structure together in rows using the funsion rbind
group2 <- data.frame(rbind(person1, person2, person3, person4))

#dataframes are 2 dimentional collections whose rows are lists and whose columns are vectors
nhanes <- read.csv('/home/ikakke/data/NHANES/data/NHANES.Analysis.csv')
nhanes = read.csv('/Users/FIBI TOMA DALYOP/Documents/machine learning intro/NHANES.Analysis.Expanded.csv')
nhanes[, 'Age']
summary(nhanes$Age)
sd(nhanes$Age)
hist(nhanes$Age)
boxplot(nhanes$Age)

table(nhanes$Sex)

nhanes[1,]

nhanes[, c('Sex', 'Age')]
nhanes[1:10, c('Age', 'Sex')]
nhanes[2:22, c('Age', 'Sex')]

#SELECT FROM dataframe
sqldf("SELECT * FROM nhanes")
sqldf("SELECT Age, Sex FROM nhanes")
sqldf("SELECT Age, Sex FROM nhanes LIMIT 10")
sqldf("SELECT Age, Sex FROM nhanes WHERE Sex='Female' LIMIT 10")


nhanes.females = sqldf("SELECT m_educ, Age, Sex, Active_Duty FROM nhanes WHERE Sex='Female'")
pie(table(nhanes.females$m_educ))
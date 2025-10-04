#Apriori Recommendation Algorithms (Association Rules)

#install.packages("arules")
require(arules)
require(tidyverse)

basket <- read.transactions('/home/ikakke/shoppers.csv', sep=',',  rm.duplicates = T)
summary(basket)
itemFrequency(basket)
itemFrequencyPlot(basket)

recommendations <- apriori(basket, parameter = list(support=0.007, confidence=0.2))

inspect(sort(recommendations, by='lift'))

#Eclat

combos <- eclat(basket, parameter = list(support=0.002, minlen=4))
inspect(sort(combos, by='support'))

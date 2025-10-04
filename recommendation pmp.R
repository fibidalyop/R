require(tidyverse)
install.packages("arules")
require(arules)

??arules

basket <- read.transactions('/users/fibi toma dalyop/documents/machine learning intro/shoppers.csv', sep = ',', rm.duplicates = T)

itemFrequency(basket)
itemFrequencyPlot(basket)
summary(basket)

arl <- apriori(basket, parameter = list(support = 0.005, confidence = 0.1))
inspect(arl)[1:10]
inspect(sort(arl, by='lift'))

ecl <- eclat(basket, parameter = list(support=0.01, minlen=4))
inspect(ecl)
inspect(sort(ecl, by='support'))[1:10]

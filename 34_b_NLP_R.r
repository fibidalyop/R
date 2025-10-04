require(tidyverse)
#install.packages("tm")
#install.packages("SnowballC")
require(tm)
require(SnowballC)

stopwords()

reviews <- read.table("reviews.tsv", quote="", header=T, sep="\t")

reviews$Review %>% 
  VectorSource() %>% 
  VCorpus() %>% 
  tm_map(content_transformer(tolower)) %>% #convert to lowercase
  tm_map(removeNumbers) %>% #remove numbers
  tm_map(removePunctuation) %>% #remove special characters 
  tm_map(removeWords, stopwords()) %>% #remove words that may not improve prediction 
  tm_map(stemDocument) %>% #reduce words to basic minimum
  tm_map(stripWhitespace) %>% #remove any remaining white space
  DocumentTermMatrix() %>% #begin to prepare to convert to matrix
  removeSparseTerms(0.99) %>% #keep the top percentage
  as.matrix() %>%  #convert to matrix so you can convert to data frame
  as.data.frame() %>% cbind(outcome=reviews$Liked) -> analytical.data.set #convert to data frame

#analytical.data.set

require(randomForest)

rfc <- randomForest(y=as.factor(analytical.data.set$outcome), x=analytical.data.set[,-97], ntree=50)
?randomForest

lrm <- glm(outcome ~ ., analytical.data.set, family = binomial)
table(analytical.data.set$outcome, predict(lrm, type='response') %>% round())

(430+367)/(430+70+133+367) #79.7

require(rpart)
dtc <- rpart(outcome ~ ., analytical.data.set, method = 'class')

predict(dtc, type='class')
table(analytical.data.set$outcome, predict(dtc, type='class'))
(451+291)/(451+291+49+209) #74.2


predict(rfc)
table(analytical.data.set$outcome, predict(rfc))
(397+339)/(397+339+103+161) #73.6

require(e1071)
svc <- svm(outcome ~ ., analytical.data.set, type = 'C-classification')
predict(svc)
table(analytical.data.set$outcome, predict(svc))
(468+389)/(468+389+32+111) #85.7

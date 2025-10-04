install.packages('tm')
install.packages('SnowballC')

require(tidyverse)
require(tm)
require(SnowballC)

stopwords()

reviews <- read.table("/users/fibi toma dalyop/documents/machine learning intro/reviews.tsv", header = T, sep = "\t", quote ="")

as.character(bodyoftext[[2]])

reviews$Review %>%
  VectorSource() %>%
  VCorpus() %>%
  tm_map(content_transformer(tolower))%>%
  tm_map(removeNumbers) %>%
  tm_map(removePunctuation) %>%
  tm_map(removeWords, stopwords()) %>%
  tm_map(stemDocument) %>%
  tm_map(stripWhitespace) %>%
  DocumentTermMatrix()%>%
  removeSparseTerms(0.99)%>%
  as.matrix() %>%
  as.data.frame() %>% cbind(outcome=reviews$Liked)-> bodyoftext

bodyoftext$outcome

require(randomForest)

##rfcn <- randomForest(y=as.factor(bodyoftext$outcome),
##                     x=bodyoftext[,-97], ntree=50)

##pred.rfcn <- predict(rfcn)

##bodyoftext$rfcn <- pred.rfcn

require(e1071)
require(rpart)

svmn<- svm(outcome~.,bodyoftext, type='C-classification')

pred.svmn<- predict(svmn)

bodyoftext$svmn <- pred.svmn

table(bodyoftext$outcome, pred.svmn)

check <- bodyoftext %>% select(also, alway, outcome)

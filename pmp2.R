require(tidyverse)
require(NHANES)
require(class)
require(rpart)
require(e1071)
require(Hmisc)

require(mltools)
data("NHANESraw")

require(caTools)

splitr<- sample.split(1:nrow(NHANESraw),0.8)
ntrain <- NHANESraw %>% filter(splitr)
ntest <- NHANESraw %>% filter(!splitr)

lr <- glm(Diabetes~Age+Gender + BMI + Race1, ntrain,family = binomial())
ntest$lr <- predict(lr, ntest, type = 'response') %>% round()
view(ntest$lr)
describe(ntest)
test.retrieved <-ntest %>% select(Age, Gender, BMI, Race=Race1,Diabetes,lr)
table(ntest$Diabetes, ntest$lr)
(3241+33)/(3241+22+298+33)
91.09%

factor(ntrain$Diabetes)







nhanes <- NHANESraw %>% select
(Age, Sex=Gender, Education, 
  Race=Race1, MaritalStatus,HomeOwn)

nhanes %>% data.table() %>% 
  one_hot() %>% as.data.frame() %>%
  tibble() -> nhanes2

nhanes3 <- nhanes2 %>% 
  mutate(seperated = 
           as.numeric('MaritalStatus_Divorced'|
                        'MaritalStatus_Seperated')

                   
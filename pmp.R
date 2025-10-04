nhanes <- read.csv("/Users/FIBI TOMA DALYOP/Documents/machine learning intro/NHANES.csv")
table(nhanes$Sex)
require(tidyverse)

table(nhanes$Sex) %>% prop.table() *100

test_data <- c(1, 5, 8, 2, 1, 7, 6, 12, 15)
summary(test_data)
IQR(test_data)
sd(test_data)

summary(nhanes$Age)
IQR(nhanes$Age)
sd(nhanes$Age)

nhanes %>% ggplot()+geom_bar(aes(x=Sex, fill=Sex))
nhanes %>% ggplot()+geom_bar(aes(x=Ethnicity, fill=Ethnicity))

nhanes %>% ggplot()+geom_histogram(aes(x=Age)


describe(nhanes)
require(Hmisc) 
plot(describe(nhanes), which='categorical')
plot(describe(nhanes[, c('Age', 'Sex', 'Ethnicity')]), which = 'categorical')


table(nhanes$Sex, nhanes$Diabetic)
table(nhanes$Sex, nhanes$Diabetic,useNA = 'ifany') %>% prop.table()*100

table(nhanes$Sex,nhanes$Ethnicity) %>% prop.table()*100
table(nhanes$Education, nhanes$Ethnicity)

nhanes %>%
  select(Sex) %>%
  table()
table(nhanes$Sex)

nhanes %>%
  group_by(Sex) %>%
  summarise(MeanAge=mean(Age), SDAge= sd(Age))

nhanes %>%
  group_by(Ethnicity) %>%
  summarise(MeanAge=mean(Age), SDAge= sd(Age))

nhanes %>%
  select(Age, Income=Annual_Family_Income) %>%
  filter(!is.na(Income)) %>%
  cor()

nhanes %>%
  select(Age, Insulin) %>%
  filter(!is.na(Insulin)) %>%
  cor()


nhanes %>%
  ggplot()+ geom_bar(aes(x=Sex, fill=Diabetic), position = 'dodge')

nhanes %>%
  ggplot()+geom_boxplot(aes(x=Age, fill=Sex))
nhanes$Age

nhanes %>%
  ggplot()+geom_point(aes(x=Age, y=Insulin))

chisq.test(table(nhanes$Ethnicity))

nhanes %>% select(Age) %>%t.test(mu=55.47691)

nigeria.today<-read.csv("/Users/FIBI TOMA DALYOP/Documents/machine learning intro/nigeria.today.csv")

nigeria.today %>%
  group_by(Education) %>% filter(!is.na(Education))%>%
  summarise(meanSalary=mean(Salary, na.rm=T), SDsalary=sd(Salary, na.rm = T))

nigeria.today %>% filter(!is.na(Age)& !is.na(Salary)) %>%
  select(Age, Salary)%>% cor()

nigeria.today %>%filter(!is.na(Age)&!is.na(Salary)) %>% ggplot()+geom_point(aes(x=Salary,y=Age),position = 'jitter')


nigeria.today %>% select(Education, Gender) %>% table() %>% chisq.test()

aov(Age~Education, nigeria.today)%>% summary()
t.test(Age~Gender, nigeria.today)

sd(nigeria.today$Age)^2
var(nigeria.today$Age)
sd(nigeria.today$Age)


aov(Age~Zone,nigeria.today) %>% summary()

t.test(Salary~DSTv, nigeria.today)

nigeria<-read.csv("/Users/FIBI TOMA DALYOP/Documents/machine learning intro/nigeria.csv")

nigeria %>% filter(!is.na(Height)&!is.na(Weight))%>%
  select(Height, Weight)%>%
  cor()

nigeria %>% filter(!is.na(Height)&!is.na(Weight))%>%
  select(Height, Weight)%>%
  cor() -> cor.w.h


nigeria %>% filter(!is.na(Height)&!is.na(Weight))%>%
  select(Height, Weight)%>%
  cov() -> cov.w.h

nigeria %>% filter(!is.na(Height)&!is.na(Weight))%>%
  select(Height, Weight)%>%
  with(sd(Height)) -> sd.h

nigeria %>% filter(!is.na(Height)&!is.na(Weight))%>%
  select(Height, Weight)%>%
  with(sd(Weight)) -> sd.w

cor.w.h * sd.w * sd.h

lm(Age~Weight,nigeria)%>% summary()

sqldf(
  "Select * from nigeria
  where
  Weight <10"
) -> Sql.ngeria

data(cars)

car_regress <- lm(dist~speed,cars)
dist_predicted <- predict(car_regress)

cars %>% ggplot()+geom_point(aes(x=speed, y=dist))+
  geom_line(aes(x=speed,y=dist_predicted))
require(tidyverse)
data()
data(iris)
data(diamonds)
require(HSAUR2)
require(mlbench)
require(gapminder)
require(NHANES)
diamonds

require(caTools)
splitter <- sample.split(1:nrow(diamonds),0.8)
training_set <- diamonds %>% filter(splitter)
test_set <- diamonds %>% filter(!splitter)

trainer_dp <- lm(price~carat,training_set)
predicted_price <- predict(trainer_dp,test_set)

test_set <- cbind(test_set, predicted_price)

test_set %>% ggplot()+geom_point(aes(x=carat, y=price),color='blue')+
  geom_line(aes(x=carat,y=predicted_price),color='red')


trainer.diamonds.all <- lm(price~carat+depth+table,training_set)
predicted.price.all <- predict(trainer.diamonds.all,test_set)

test_set<- cbind(test_set,predicted.price.all)

test_set$carat.sq <- 3*test_set$carat^2
training_set$carat.sq <- 3*training_set$carat^2
trainer.poly.dia <- lm(price~carat.sq + carat, training_set)
predicted.price.poly <- predict(trainer.poly.dia,test_set)

test_set$Poly.predicted <- predicted.price.poly

test_set %>% ggplot()+geom_point(aes(x=carat, y=price),color='red')+
  geom_line(aes(x=carat, y=predicted.price.all),color='green')+
  geom_line(aes(x=carat, y=predicted_price),color='blue')+
  geom_line(aes(x=carat, y=Poly.predicted),color='pink')+
  geom_line(aes(x=carat, y=predicted.svm),color='orange')+
  geom_line(aes(x=carat, y=predicted.dtr),color='brown')

flower = as.data.frame(list(Petal.Length=3.2, Petal.Width=1.8, Sepal.Width=2.2)) 


require(e1071)
require(rpart)

trainer.svm <- svm(price~carat+depth+table,training_set, type='eps-regression')
predicted.svm <- predict(trainer.svm,test_set)

test_set$predicted.svm <- predicted.svm

trainer.dtr <- rpart(price~carat+depth+table,training_set)
predicted.dtr <- predict(trainer.dtr,test_set)

test_set$predicted.dtr <- predicted.dtr

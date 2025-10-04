require(tidyverse)

#Additional packages that contain data
require(HSAUR2)
require(mlbench)
require(gapminder)
require(NHANES)

data()
data(iris)
data(diamonds)

#predict the price of diamonds based on carat

predictor <- lm(price ~ carat, diamonds)
#y(dependent variable)=x(independent variable), the 
#lm (linear model for linear regression, determines the slope and intercept)

predicted_prices <- predict(predictor)

diamonds <- cbind(diamonds, predicted_prices)

diamonds %>% 
  ggplot() + 
  geom_point(aes(x=carat, y=price), color='blue')

diamonds %>% 
  ggplot() + 
  geom_line(aes(x=carat, y=predicted_prices), color='red')

diamonds %>% 
  ggplot() + 
  geom_point(aes(x=carat, y=price), color='blue') + 
  geom_line(aes(x=carat, y=predicted_prices), color='red')


#concept of training and testing datasets
#install.packages("caTools") #install caTools used for splitting datasets
require(caTools)

splitter <- sample.split(1:nrow(diamonds), 0.8)
#table(splitter) %>% prop.table()

training_set <- diamonds %>% filter(splitter) #training set with 80% of the data
test_set <- diamonds %>% filter(!splitter) #testing set with 20% of the data

trainer <- lm(price ~ carat, training_set)

test_predicted_price <- predict(trainer, test_set)

test_set = cbind(test_set, test_predicted_price)



require(tidyverse)
require(caTools)

data("iris")

splitter = sample.split(1:nrow(iris), 0.8)
training_set = iris %>% filter(splitter)
test_set = iris %>% filter(!splitter)


linear regression
regressor_linear <- lm(Sepal.Length ~ Petal.Length, training_set)
regressor_multi <- lm(Sepal.Length ~ Petal.Length + Sepal.Width + Petal.Width, training_set)

training_set$Petal.Length.2 <- training_set$Petal.Length^2
training_set$Petal.Length.3 <- training_set$Petal.Length^3

test_set$Petal.Length.2 <- test_set$Petal.Length^2
test_set$Petal.Length.3 <- test_set$Petal.Length^3

regressor_poly <- lm(Sepal.Length ~ Petal.Length  + Petal.Length.3, training_set)
regressor_poly <- lm(Sepal.Length ~ Petal.Length  + Petal.Length.3 + Sepal.Width + Petal.Width, training_set)
summary(regressor_poly)

Sepal.Length.lin <- predict(regressor_linear, test_set)
Sepal.Length.multi <- predict(regressor_multi, test_set)
Sepal.Length.poly <- predict(regressor_poly, test_set)


test_set$Sepal.Length.poly <- Sepal.Length.poly



test_set %>% ggplot() + 
  geom_point(aes(x=Petal.Length, y=Sepal.Length)) + 
  geom_line(aes(x=Petal.Length, y=Sepal.Length.lin)) + 
  geom_line(aes(x=Petal.Length, y=Sepal.Length.multi), color='red') + 
  geom_line(aes(x=Petal.Length, y=Sepal.Length.poly), color='blue') 


flower = as.data.frame(list(Petal.Length=3.2, Petal.Width=1.8, Sepal.Width=2.2)) 
predict(regressor_multi, flower)

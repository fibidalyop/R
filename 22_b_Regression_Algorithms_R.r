require(tidyverse)

data(cars)

cars %>% ggplot() + geom_point(aes(x=speed, y=dist)) + geom_line(aes(x=speed, y=dist_predicted))

cars_regress = lm(dist ~ speed, cars)
dist_predicted = predict(cars_regress)

cars <- cbind(cars, dist_predicted)

dist = 3.932*speed + -17.579
dist = 3.932*4 + -17.579

bmi_model = lm(BMI ~ Gender + Poverty + Age + Race1, nhanes)
summary(bmi_model)

predict(bmi_model)

nhanes %>% 
  filter(!is.na(BMI) & !is.na(Gender) & !is.na(Poverty) & !is.na(Age) & !is.na(Race1) ) %>% 
  #filter(Age < 19) %>%
  ggplot() + 
    geom_point(aes(x=Age, y=BMI), color='red') + 
    geom_line(aes(x=Age, y=predict(bmi_model)))










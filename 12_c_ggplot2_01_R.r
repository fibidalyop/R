#GG = Grammer of graphics
#ggplot
#geom_******* which should contain aes()

#Some basic plots
nhanes %>% ggplot() + geom_bar(aes(x=Education)) #Barplot
nhanes %>% ggplot() + geom_boxplot(aes(x=Age)) #Boxplot
nhanes %>% ggplot() + geom_histogram(aes(x=Age)) #Histogram
nhanes %>% ggplot() + geom_point(aes(x=Age, y=BMI)) #Scatterplot
nhanes %>% ggplot() + geom_line(aes(x=Age, y=BMI)) #line

#Modifying Aesthtics
nhanes %>% ggplot() + geom_bar(aes(x=Education, fill=Education)) #Barplot
nhanes %>% ggplot() + geom_bar(aes(x=Education, color=Ethnicity)) #Barplot
nhanes %>% ggplot() + geom_point(aes(x=Age, y=BMI, shape=Education, color=Sex)) #Scatterplot

#combining charts
cars %>% ggplot() + geom_point(aes(x=speed, y=dist))
cars %>% ggplot() + geom_line(aes(x=speed, y=dist))

cars %>% 
  ggplot() + 
  geom_point(aes(x=speed, y=dist)) + 
  geom_line(aes(x=speed, y=dist), color="red")


#Modifying chart features
nhanes %>% ggplot() + geom_bar(aes(x=Education), fill='orange') #Barplot
nhanes %>% ggplot() + geom_bar(aes(x=Education, fill=Sex), position="dodge") #Barplot

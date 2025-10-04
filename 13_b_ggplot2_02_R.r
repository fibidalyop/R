#GGplot2 continued
=======================

ggplot() + #initializes
  geom_****(aes(x, y, fill, color, shape), position, color, fill, breaks) + #geometry
  scale_color_manual(c()) + #scales different attributes 
  annotate("text", x, y) + #annotation
  facet_wrap(~x) #facet_grid(x~y)


nhanes %>% 
  group_by(Age, Sex) %>% 
  summarize(Mean_BMI=mean(BMI, na.rm=T)) %>% 
  ggplot() + 
    geom_line(aes(x=Age, y=Mean_BMI, color=Sex)) + 
    geom_point(aes(x=Age, y=Mean_BMI, color=Sex)) + 
    facet_wrap(~Sex) 

nhanes %>% 
  group_by(Age, Sex) %>% 
  summarize(Mean_BMI=mean(BMI, na.rm=T)) %>% 
  ggplot() + 
  geom_smooth(aes(x=Age, y=Mean_BMI, color=Sex)) 


nhanes %>% 
  group_by(Age) %>% 
  summarize(Mean_BMI=mean(BMI, na.rm=T)) %>% 
  ggplot() + 
  geom_smooth(aes(x=Age, y=Mean_BMI)) + 
  geom_hline(yintercept = 30, color='red', linetype='dashed') + 
  annotate("text", x=60, y=28, label="Sample text") + 
  xlab("Age in population") + 
  ylab("Mean Body Mass Index (BMI)") + 
  labs(title="Population BMI changes by Age")

nhanes %>% ggplot() + geom_boxplot(aes(x=Age, y=Ethnicity, fill=Ethnicity )) + facet_wrap(~Sex)

nhanes %>% ggplot() + geom_histogram(aes(x=Age), color='white', bins=10)

nhanes %>% ggplot() + geom_density(aes(x=Age, color=Sex))



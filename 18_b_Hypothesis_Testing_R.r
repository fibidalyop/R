#Statistics - Hypothesis testing & Significance testing

#Quantitative - Continuous
#Qualitative - Binary or Categorical

#Univariate Analysis
#Binary & Categorical - Freq and Prop 
  #[Bar plots]
  #Chisquared test - (Goodness of fit test)
#Continuous - Mean, SD, Median and IQR 
  #[Boxplots and Histograms]
  #t-test

#Bivariate Analysis
#Binary vs Binary, Binary vs Categorical, Categorical vs Categorical - 2 way tables (freq and prop)
  #Barplots - stacked or grouped
  #Chisquared test
#Binary vs Continuous - Mean(SD) or Median(IQR) at the different levels of Binary
  #Grouped box plots
  #t-test
#Categorical vs Continuous - Mean(SD) or Median(IQR) at the different levels of Categorical
  #Grouped box plots
  #ANOVA (ANalysis Of VAriance)
#Continuous vs Continuous -Correlations
  #Scatter plot


nigeria.today <- nigeria %>% select(ID, SurveyYr, Age, Education, Gender, Zone, DSTv, civil_service, Height, Weight, Salary=HHIncomeMid)

nigeria.today$Gender %>% table() %>% prop.table()*100

nigeria.today$Age %>% summary()
nigeria.today$Age %>% sd()
nigeria.today$Age %>% IQR()

nigeria.today %>% ggplot() + geom_bar(aes(x=Zone, fill=Zone))
nigeria.today %>% ggplot() + geom_boxplot(aes(x=Salary))

nigeria.today %>% with(table(Education, Gender)) %>% prop.table()*100

nigeria.today %>% ggplot() + geom_bar(aes(x=Zone, fill=Education), position='dodge')

nigeria.today %>% 
  group_by(Education) %>% 
  summarize(MeanSalary=mean(Salary, na.rm=T), SDSalary=sd(Salary, na.rm=T))

nigeria.today %>% 
  group_by(Education) %>% 
  summarize(MeanSalary=mean(Salary, na.rm=T), SDSalary=sd(Salary, na.rm=T))
  
nigeria.today %>% ggplot() + geom_boxplot(aes(x=Salary, fill=Education))

nigeria.today %>% filter(!is.na(Salary) & !is.na(Age)) %>% select(Salary, Age) %>% cor()

  
nigeria.today %>% ggplot() + geom_point(aes(x=Salary, y=Age), position='jitter')


table(nigeria.today$Zone) %>% chisq.test()
table(nigeria.today$Zone, nigeria.today$Education) %>% chisq.test()

t.test(Age ~ Gender, nigeria.today)

#Categorical vs Continuous - ANOVA

sd(nigeria.today$Age)^2
var(nigeria.today$Age)

aov(Age ~ Zone, nigeria.today) %>% summary()


t.test(Salary ~ DSTv, nigeria.today)


#AB-Testing


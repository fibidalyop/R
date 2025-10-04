#Data science / Statistics + Computer Science
#Qualitative ($ considers all qualitative data as Character)
# #Categorical (multiple levels)
#   #Nominal (named)
#   #Ordinal (has inherent order)
# #Binary (2 levels)
#Quantitative (R considers all quantitative data as numeric)
# #Continuous
# #Discrete (Count)


#R as a programing language
# #Data types
#   #vectors***
#   #lists***
#   #data frames***
# #operators
# #Control stucture - Logic (if and else statements)
# #Control structurre - Loops

a <- c("orange", 'banana', 'apple', 'guava', NA, 'guava', 'guava', 'apple', 'orange', 'orange', 'guava')

barplot(table(a))

a = factor(a, levels=c( 'Banana', 'Apple', 'Guava', 'Orange'))

b = c('monday', 'tuesday', 'monday', 'wednesday', 'tuesday', 'friday', 'thursday', 'sunday', 'saturday', 'monday', 'wednesday', 'saturday', 'monday', 'thursday')
b = factor(b)
b = factor(b, levels=c('sunday', 'monday', 'tuesday', 'wednesday', 'thursday', 'friday', 'saturday'), ordered=T)
b

d = c('low', 'medium', 'low', 'low', 'low', 'high', 'high', 'medium', 'medium', 'high', 'high', 'high', 'high', 'high', NA, 'low', 'high', NA)
d = factor(d)
d %>% table(useNA = 'ifany') %>% barplot() #easy
d <- as.character(d)
d[is.na(d)] <- 'Missing'
d = factor(d)
d

temp_colors = c('#a50026','#d73027','#f46d43','#fdae61','#fee090','#ffffbf','#e0f3f8','#abd9e9','#74add1','#4575b4','#313695')

nhanes %>%
  ggplot() + 
    geom_bar(aes(x=Ethnicity, fill=Ethnicity)) + 
    scale_fill_manual(values=temp_colors)

data(NHANES)

NHANES %>% 
  group_by(Race1, Age) %>% 
  summarize(Systolic=mean(BPSysAve), Diastolic=mean(BPDiaAve), BMI=mean(BMI)) %>% 
  filter(!is.na(Systolic), !is.na(BMI)) %>% 
  ggplot() + 
    geom_point(aes(x=Systolic, y=Diastolic, color=Race1, size=BMI), alpha=0.5) + 
    scale_size(range=c(1, 10)) +
    transition_time(Age) + 
    ease_aes('linear')

 
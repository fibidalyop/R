#Cleaning Ethnicity by creating another variable race

table(nhanes$Ethnicity) #see the main variable and the levels and frequencies

#combine multiple groups into a new race variable
nhanes$Race[nhanes$Ethnicity %in% c('Mexican American', 'Other Hispanic')] <- 'Hispanic' 

#converting variable values to new values
nhanes$Race[nhanes$Ethnicity %in% c('Non-Hispanic Black')] <- 'Black'
nhanes$Race[nhanes$Ethnicity == 'Non-Hispanic White'] <- 'White'

#converting the remaining (missing or NA) to a value (eg others)
nhanes$Race[is.na(nhanes$Race)] <- 'Others'

#comparing the new variable to the original
table(nhanes$Race)
table(nhanes$Ethnicity)

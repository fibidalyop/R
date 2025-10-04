nhanes <- tibble(nhanes)
nhanes

nhanes.first <- sample_n(nhanes, 1000)%>% select(SEQN, Age, Sex, Ethnicity)
nhanes.second <- sample_n(nhanes, 1000)%>% select(SEQN,Education, Sex, Marital_Status)

nhanes.full.join <- nhanes.first %>% full_join(nhanes.second, by='SEQN')
nhanes.inner.join <- nhanes.first %>% inner_join(nhanes.second, by='SEQN')
nhanes.left.join <- nhanes.first %>% left_join(nhanes.second, by='SEQN')
nhanes.right.join <- nhanes.first %>% right_join(nhanes.second, by='SEQN')
 
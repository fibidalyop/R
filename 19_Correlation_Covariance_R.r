require(tidyverse)
nigeria <- read.csv(nigeria)

nigeria$Weight
nigeria$Height


nigeria %>% 
  filter(!is.na(Weight) & !is.na(Height)) %>%
  select(Weight, Height) %>% 
  cor() -> cor.weight.height.matrix

nigeria %>% 
  filter(!is.na(Weight) & !is.na(Height)) %>%
  select(Weight, Height) %>% 
  cov() ->cov.weight.height.matrix

#cor*sd(x)*sd(y) = cov(x, y)
nigeria %>% 
  filter(!is.na(Weight) & !is.na(Height)) %>%
  with(sd(Height)) ->sd.height

nigeria %>% 
  filter(!is.na(Weight) & !is.na(Height)) %>%
  with(sd(Weight)) -> sd.weight

cor.weight.height.matrix['Weight', 'Height'] * sd.height * sd.weight -> cov.wight.height
#cov.weight.height.matrix['Weight','Height'] is the same as cov.wight.height



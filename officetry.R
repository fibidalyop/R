pldat <- read_xlsx("/Users/FIBI TOMA DALYOP/Documents/machine learning intro/NCTO.xlsx")

table(pldat$Gender)
sum.pldat<- pldat %>% group_by(LGA) %>% summarise(counts=n())

clean.pldat <- pldat %>% filter(!(LGA %in% c('8111686338','8178321973','9033631351',NA)))
sum.clean.pldat<- clean.pldat %>% group_by(LGA) %>% summarise(Count_of_HHs=n(), Total=sum(Count_of_HHs))

clean.pldat.sql <- sqldf(
  "SELECT * FROM pldat
  WHERE LGA != '8111686338'|'8178321973'|'9033631351' "
)
sum.pldat.sql<- clean.pldat.sql %>% group_by(LGA) %>% summarise(counts=n())

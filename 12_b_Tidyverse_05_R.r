#Tidyverse - group of packages that imporve R
#Hmisc
#dplyr - select, filter, mutate, arrange, bind_rows, joins, group_by, summarize
#tidyr - pivot_longer and pivot_wider
#lubridate - this package improves working with dates

#create non standard date as character variables
a = "30/06/2014" #Nigerian
b = "30-06-2014" #Nigerian
d = "30/06/14" #Nigerian
e = "30-06-14" #Nigerian
f = "06/30/2014" #American
g = "06/30/14" #American
h = "06-06-2014" #American
k = "2014-06-30" #Standard as character

#cleaning date format and standardizing 
dmy(a) 
dmy(b)
dmy(d)
dmy(e)

mdy(f)
mdy(g)
mdy(h)

ymd(k)

#determine the part of the calendar with 
#details including 
#day, week, month, year, week day and day in year
day(dmy(a))
month(dmy(a))
year(dmy(a))
wday(dmy(a))
yday(dmy(a))
week(dmy(a))

#allows dates to be added or subtracted
dmy(a) + days(43)
dmy(a) + weeks(1)
dmy(a) + months(1)
dmy(a) + years(1)

today = ymd("2021-08-05")
#class(today)
dob = dmy("3/9/85")

#round rounds up to nearest whole number, ceil rounds up, floor rounds down
age = floor(as.numeric(today - dob)/365.25)

#using system variable to get date or time
as.numeric(Sys.Date() - dob)/365.25
Sys.time()
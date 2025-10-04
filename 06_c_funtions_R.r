#Naming conventions
#alphanumeric but always starting with letters of the alphabet.
#valid names:
#i, a, apple, fruit, age, etc, a2, age3, etc, 
#underscore is also valid: student_name, student_age, first_salary, starting_price
#In R "." is also valid as it is not reserved: student.name, student.age, first.salary, starting.price
#other valid names: student.2, student_age.2
#invalid: 
#1a

#scientific notation for extreme numbers
a = 1e+10
b = 1e+7
d = 1e-7
a/b
a*d

#functions
#f(x)
ages <- c(12, 24, 15, 62)
mean(ages)
#(12 + 24 + 15 + 62)/4
sum(ages)
length(ages)

print("hello world")

paste("hello", "world", sep=" and ")

log(10)
log10(10)
#user defined functions

sqrt(532.3)

rinji = function(x){
  sumx = sum(x)
  nx = length(x)
  return(sumx/nx)
}

rinji(ages)

#velocity
velocity = function(distance, time){
  return(distance/time)
}

velocity(300, 3)
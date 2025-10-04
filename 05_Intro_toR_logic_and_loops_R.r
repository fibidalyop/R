#key(Boolean condition){expression}
#if(Boolean condition){expression} #construct for logic
#for(item in collection){expression} #construct for loops

#Logic

if(TRUE){
  #Do something
  print('This is the truth')
} else {
  print("This is false")
}

if(FALSE){
  #Do something
  print('This is the truth')
} else {
  print("This is a lie")
}

x <- 4
y <- 5

if(x == y){
  print("wow this worked")
} else {
  print("oh no they are not equal")
}

fruits <- c('orange', 'guava', 'grapes')

if('guava' %in% fruits){
  print("authentic fruit")
} else {
  print("who you want decieve?")
}

#the first part of the code block that evaluates to true gets its expression run.
#if nothing evaluates to true then the else block runs
if('apple' %in% fruits){
  print("yes o apple de!")
} else if('banana' %in% fruits){
  print('yes o banana de!')
} else {
  print('lol, e no de!')
}

#ternary is logical with if/else only and one line of expression
#ifelse(condition, expression for true, expression for false)
ifelse(x == y, print('they are equal'), print('they are unequal'))

#practical application of ternary in data cleaning (can this be used when dealing with more than two variables?)
people = c('m', 'f', 'm', 'f', 'f', 'f')
people = ifelse(people == 'm', 'Male', 'Female')

#Loops
#for loop - with collections. Most used
#while loop 
#repeat loop 

#item is named on the fly
for(fruit in fruits){
  print(fruit)
}

#vector arithmetic
scores = c(1, 3, 2, 5, 7, 12, 5, 6, 1, 23, 13, 18)
(scores / 25)*100

matrix(1:100, nrow=10)
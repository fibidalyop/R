#variable assignement
x = 4
y = 5
ages = c(10, 15, 11, 17, 14, 16, 11)
fruits = c('mango', 'apple', 'guava', 'guava', 'mango', 'guava')
color <- 'red'

class(x)
class(ages)
class(fruits)

#creating lists as associative collections with key value pairs
basket = list(x = 4, y= 5, ages = c(10, 15, 11, 17, 14, 16, 11), fruits = c('mango', 'apple', 'guava'))
basket$ages[4]

#operators: these are symbols used as part of the programming construct
#assignment operators = or <-
#mathematical operators +, -, *, /, ^ (power), %% (modulus for remainder), exp(), sqrt(), log(), log(), sin(), cos(), tan(), abs()
#comparison operators == (double equal to used for comparison), >, <, >=, <=, !=
#logical operators &(and), | (or), %in% (in)
#special operators ! (not), %>% (pipe)

#assignment operator
z <- 10 #example of using the arrow to assign a value
i = 1 #using the single = 

#mathematical operators
1 + 1 #addition
x + y
x - y #subtraction
x * y #multiplication
x / y #division
x^y #raising to power x raised to power y
y%%x #modulus for remainder ie when u divide y by x what is the remainder?
exp(x) #exponent
sqrt(x) #square root
x^0.5 
#BODMAS (PEMDAS) rules still are applicable - operator precedence 
x^(1/2)
log(x)
log10(x)
sin(x)
cos(x)

#R vector arithmetic operates by index
math <- c(10, 78, 92, 65, 8)
english <- c(87, 71, 88, 52, 48)
physics <- c(35, 70, 90, 53, 12)

(math + english + physics)/3

#vector recycling is something to look out for! It usually isnt what u want.
m = c(1, 3, 2, 5, 6)
n = c(2, 5, 8, 9, 1, 1, 1, 3, 2, 0)

m + n

math + 8


#comparison operators
#comparison operators will evaluate and return a logical (Boolean)

x == y #equal to
x == x 
x == 4
y == 5
x > y # greater than
y > x 
x <= y #less than or equal to
x != y # not equal to

#character variables can be compared using ==, !=
color != 'green'

#logical operators
#evaluate multiple logical (Booleans)

#when using & if anything is False it evaluates to False
T & T
T & F
F & F
#when using | if anything is True it evaluates to True
T | T
T | F
F | F

(x == y) & (x <= y) & (z > (x+y))
#F & T & T
#F

((x < y) & (x != y)) | ((x < z) & (z != z))
#(T & T) | (T & F)
#T | F
#T

#mathematical, comparison, logical. 
x + y == 10 | x + y < 15
((x + y) == 10) | ((x + y) < 15)

#the %in% operator tests if an item is in a collection of items
ages
1 %in% ages
10 %in% ages
'mango' %in% fruits
'kulikuli' %in% fruits

#! negates booleans (logicals)
!FALSE
!('kulikuli' %in% fruits)

#pie(table(fruits))

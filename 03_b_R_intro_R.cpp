#Data types
#Operators
#Control Structure - Logic
#Control Structure - Loops
#Functions
#Manipulation
#Visualization
#Analysis (Statistical, ML, DL)

#Qualitative (character), Quantitative (numeric)
#Strings, Integers, Floats, Booleans, collections[Sets, List, Tuples, Dictionaries], None

#Datatypes in R
#Character these are enclosed in quotes
#Numeric (Integers, Double), simply numbers
#Logical - TRUE, FALSE, T, F, NA

class(1.3)
class("Hello world")
class(NA)

#Collections in R
#Vectors (1 dimensional, numeric indexed)
#Matrices (2 dimensional, numeric indexed)
#Lists (associated arrays)
#DataFrames (complex collections)

class(c(1, 4, 8, 2, NA))
class(c(T, T, F, T, NA))
class(c('red', 'orange', 'yellow', 'green', NA))

#R is 1 indexed
c('red', 'orange', 'yellow', 'green', NA)[30]

#Shortcut for creating numeric vectors
1:100

#creating a matrix
#matrices are 2 dimensional and to index require a row and column number
matrix(1:100, nrow = 10)

matrix(1:100, nrow = 10)[5,4]

c('red', 'orange', 'yellow', 'green', NA)[c(1, 3)]

colors = c('red', 'orange', 'yellow', 'green', NA)
counts = c(1, 4, 8, 2, NA)
bools = c(T, T, F, T, NA)

together = list(clrs=colors, nums=counts, bls=bools, name='Bess')
together[[1]][1]
together$clrs[1]

#type casting
as.character(1)
as.numeric("1")
as.numeric(FALSE)

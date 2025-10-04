#loops - while loops.

#construct in R - component(logical){expression}
#if construct - if(logical){expression}
#if(logical){
#    expression
#}
#
#if(logical){
#   expression
#} else {
#  alternate expression
}
#
#if(logical){
#
#} else if(another logical){
#
#} 
#... 
#else{
# if all logicals evaluate to false
#}
#ternary - ifelse(logical, expression, alternate expression)


#for construct - for(item in collection){expression}
#while construct- while(logical){expression}

#be careful of the infinite loops
i = 1
while(i < 10){
  print('wow')
  i = i + 1
}
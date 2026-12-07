def sumFunction(x,y):
    return  x+y


sum = lambda  x,y :x+y
print(sum(10,20))


val = sumFunction(1,2)
print(val)


squareList = lambda x: x*x
list1 = [1,2,3,4,5]

print(list(map(squareList,list1)))

for i in map(squareList,list1):
 print(i)
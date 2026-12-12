# set data type , with curly braces{}
# tuples with paranthesis, ()
# list data type with squre brackets[]



# set will not maitaing order , and cannot access by using indecies/indexes as the order is not maintained.


set1 = {"Praneeth","Chakravarthi","Diguvapalem","PRaneeth"}

print(set1)


# print(set1["Praneeth"]) #cannot access by index , will throw error.

# methods in Set , add(), remove(), discard() this method will removed if the element exist else no error will trigger ,pop()
# it remove the element randomly.. not like in list to remove the last element
set1.pop() # removes randomly
print(set1)

set1.discard("Dhoni")
print(set1)

set2 = {1,2,3}

set3 = {4,5,6,7,8,9,2,3,1}

c = set2.union(set3)# including all the elements in set2 and unique elements in Set3 ,
print(c)

d = set2.intersection(set3) # common element in both sets.
print(d)

e  = set3.difference(set2) # all the elements in this set3 and not in the other set which is set2
print(e)


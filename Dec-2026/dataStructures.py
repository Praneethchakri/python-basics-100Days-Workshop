# list data Type
# mutable, ordered,

list1 = [4,6,7,1,2]

print(list1)

print(len(list1))
print(list1[:9])

list1.append(19)# append method will add the element at the end of the list
print(list1)

list1.pop()
print(list1)
list2 = [90,98,99,100]
list1.extend(list2) # to add two lists into single list , by adding the elements at the end of the list.
print(list1)

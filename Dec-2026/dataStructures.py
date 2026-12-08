# list data Type
# mutable, ordered

# List methods.
# append(value /list of elements ),insert(index,value),pop(removes the last element),reverse(),sort()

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

list1.append(101)
print(list1)

list1.insert(1,102) # add the element in index,
print(list1)

list1.remove(1); # it removes the element , 1 is not the index ,its value
print(list1)

list1.reverse();
print(list1)

list1.sort()
print(list1)

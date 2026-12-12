
# tuples are ordered and immutable
# tuples are faster than list as its immutable. and Python optimized the tuples.
# tuple Unpacking
# tuple methods count(),index()

_tuples_ = (3,2,3,)
print(_tuples_)

# _tuples_[2] = 9 #TypeError: 'tuple' object does not support item assignment

print(_tuples_)

#tuple with single element

_tuple_single_ = (200,) # paranthesis is used for tuple, and to make this as a tuple by adding ',' at the end of tuple

print(_tuple_single_)

_tuple_upack_ = (1, 4, 6 ,8, 10)
a,b,c,d,e = _tuple_upack_ # assigning the elements from tuple to variables by unpacking.
print(type(_tuple_upack_))
print(a,b,c,d,e)

# major tuple methods in python, i.e : count(), index()

_tuple_data_ = ("Praneeth","Persistence","Focus","Consistency","Praneeth",)

print(_tuple_data_[2]) # finding element by index value

print(_tuple_data_.count("Praneeth")) # Prints the occurances of elemetn

print(_tuple_data_.index("Praneeth")) # prints the first occurance if the multiple  elements are exist. like eg index 0 value will print.

print(_tuple_data_.index("Focus"))







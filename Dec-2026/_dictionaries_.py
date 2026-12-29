# dictionary is a data type which is stored in key value format,
# dictionary will maintain insertion order from 3.7 python version, befor that its not gurenteed
#

users = (
    {"name":"Praneeth","age":36},
    {"name":"Sushma","age":34},
    {"name":"PrajnaSri","age":24},
    {"name":"Shreyansh","age":18}
)

print(users[0]["age"])


# dict function in python to convert the list to dictionary


friends = [("Praneeth",36),("Ramana","35"),("Kumar",36)]

print(type(friends))
print(friends)

friend = dict(friends)# using dict fucntion we can convert the list of tuples into dictionary as key value pair
print(type(friend))

print(friend)







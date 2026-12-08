# actual way to print 5 tables,

num = 5
table = []
for i in range(1,11):
    table.append(num*i)

print(table)


# using List comprehenstion is simplified the code into a sigle line.


table = [num * i for i in range(1,11)]
print(table)




teamName = ["Sachin","Dhoni","Rohit"]

for jerseyNum in (10,7,45,):
    teamName.append(jerseyNum)

print(teamName)


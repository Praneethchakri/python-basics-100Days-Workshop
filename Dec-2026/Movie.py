class Movie:
    def __init__(self,movie_name,movide_director):
        self.name = movie_name
        self.director  = movide_director




movie0 = Movie('The Avator','James Camaron')

print(movie0.name)
print((movie0.director))

# range()
for i in range(8,10):
    print(i)
# in built methods

# int()
print(int(9.0))
# str()
print(str(9))
print(type(str(9)))

# len()
listData = [3,5,7,8,9]
print(len(listData))

# sum()
print(sum(listData))

# min()
print(min(listData))
# max()
print(max(listData))

# round()
x = 98.09
print(round(x))

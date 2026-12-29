

my_students  = {
    'name':'Praneeth',
    'marks' : [67,88,87,89,91,67]
}

print(type(my_students))




def avg_std_marks(student):
    return sum(student['marks'])/len(student['marks'])
    # marks = dict.get('marks')
    # total = sum(marks)/6
    # print(total)

print(avg_std_marks(my_students))


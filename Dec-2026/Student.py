class Student:

    def __init__(self,std_name,std_marks):
        self.name = std_name
        self.marks = std_marks

    def average_Marks(self):
        return sum(self.marks)/len(self.marks)




std0 = Student('Praneeth',[89,89,78,90,67])

std1 = Student('Ramesh',[89,89,78,90,100])
print(std0.name)
print(std0.marks)
print(std0.average_Marks())
print(std1.average_Marks())
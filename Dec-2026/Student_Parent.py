class Student:

    def __init__(self,name,address):
        self.name = name
        self.address = address
        self.marks=[]

    def __repr__(self):
        return f"Name of the Student {self.name} and address is {self.address}"



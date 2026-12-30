from Student_Parent import Student


class WorkingStudent(Student):

    def __init__(self, name, address, salary):
        super().__init__(name, address)
        self.salary = salary

    def __repr__(self):
        return f"Name of the Student {self.name} and address is {self.address} and Salary is {self.salary}"

    @property
    def workingStdSalary(self):
        return self.salary * 40

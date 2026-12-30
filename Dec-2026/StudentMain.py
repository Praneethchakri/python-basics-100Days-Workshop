from Student_Parent import Student
from WorkingStudent import WorkingStudent

class StudentMain:

    sp = Student("Praneeth","Bangalore")
    print(sp)

    ws = WorkingStudent("Praneethchakravarthi","Germany",70)
    print(ws)
    print(ws.workingStdSalary)# By annotating the method with @property Annotation.
    # print(sp.workingStdSalary()) # child class method cannot be accessed by Parent class object ref. but in  vice versa


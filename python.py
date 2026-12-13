class Employee:# Online Python coclass Employee:
    def __init__ (self,name,salary):
        self.name=name
        self.salary=salary
    def calculate_salary(self):
        return name,salary
class Developer(Employee):
    def calculate_salary(self):
       
        salary=self.salary+self.salary*20/100
        return [self.name,salary]
class Manager(Employee):
    def calculate_salary(self):
  
        salary=self.salary+self.salary*30/100
        return [self.name,salary]
class Intern(Employee):
    def calculate_salary(self):
        salary=self.salary+2000
        return [self.name,salary]
name=input("Enter the name:")
salary=int(input("Enter the salary:"))
e=Employee(name,salary)

while True:

    choice=int(input("Enter the choice(1-4):"))
    if(choice==1):
        e=Developer(name,salary)
        print(e.calculate_salary())
    elif(choice==2):
        e=Manager(name,salary)
        print(e.calculate_salary())
    elif(choice==3):
      e=Intern(name,salary)
      print(e.calculate_salary())
    else:
      print("Exit")
      break;
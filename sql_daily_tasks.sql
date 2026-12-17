CREATE DATABASE Day2_Practice;
USE Day2_Practice;

CREATE TABLE Students (
    RollNo INT,
    Name VARCHAR(50),
    Age INT,
    Department VARCHAR(30),
    Marks INT
);

INSERT INTO Students VALUES
(101, 'Arun', 18, 'CSE', 85),
(102, 'Priya', 19, 'ECE', 92),
(103, 'Kavin', 18, 'IT', 76),
(104, 'Divya', 20, 'CSE', 88),
(105, 'Ravi', 19, 'ECE', 92);

SELECT * FROM Students
Select DISTINCT Department from Students;
Select *from Students ORDER BY Age; 
Select *from Students ORDER BY Age DESC;
Select *from Students limit 3; 
select *from Students where age>18; 
select Department,count(*) from Students group by Department; 
select Department ,count(*) from Students group by Department having count(*)>1; 
select count(*) as totalstudents from Students; 
select sum(Marks) as total_marks from Students; 
select min(Marks) as min_marks from Students; 
select max(Marks) as max_marks from Students; 
select avg(Marks) as average from Students; 
select min(Marks),max(Marks)  from Students; 
create table Department(DeptID INT PRIMARY KEY,Dept_Name VARCHAR(20));
create table Student_Details(Roll_no INT PRIMARY KEY,Name VARCHAR(20),DeptID INT,foreign key(DeptID) references Department(DeptID));
insert into Department values(1,'CSE'),(2,'IT'),(3,'ECE');
insert into Student_Details values(101,"Arun",1),(101,"Ajay",2),(103,"Rani",3);
insert into Student_Details values(101,"Arun",5),(102,"Ajay",4)

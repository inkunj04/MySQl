show databases;
 
create database student;
use student;

create table students(
 studentID int primary key,
 name char(30),
 score int
);

insert into students values
(1,'Alice',88),
(2,'Daniel',92),
(3,'Maria',79);

select * from students;

-- Q) the students whose score is higher than that average.
-- you can find the answer step by step let me show you
-- first find avg score
select avg(score) from students; -- 86.33
-- now the main query
select * from students
where score > (select avg(score) from students);

-- -- sql executes inner query first

-- Q2) 

create table employees(
	employeeID int primary key,
    name char(30),
    salary int,
    departmentID int,
    FOREIGN KEY (DepartmentID) REFERENCES Department(DepartmentID)
);
create table department(
	departmentID int primary key,
    departmentName char(30),
    location varchar(30)
    -- foreign key (departmentID) references employees(departmentID) X wrong
);
-- foreign key is always created in the table that depends on another table.
-- here Employees depends on Departments, One department can have many employees, Every employee belongs to one department
drop table employees;

INSERT INTO Department (DepartmentID, DepartmentName, Location)
VALUES
(10, 'HR', 'New York'),
(20, 'Engineering', 'Chicago'),
(30, 'Sales', 'New York');

INSERT INTO Employees (EmployeeID, Name, Salary, DepartmentID)
VALUES
(1, 'Alice', 80000, 10),
(2, 'Bob', 60000, 10),
(3, 'Charlie', 90000, 20),
(4, 'Diana', 75000, 20),
(5, 'Evan', 50000, 30);

rename table department to departments; -- OR alter table department to departments;
select * from departments;

-- Q2) the employee(s) whose salary matches that maximum value.
select max(salary) from employees;
select * from employees 
where salary = (select max(salary) from employees);

-- Q3) 2nd highest salary

select distinct salary
from employees
order by salary desc
limit 1 offset 1;

-- OR

select max(salary) as Second_Highest_Salary
from employees
where salary < (
	select max(salary)
    from employees
);

/*
In WHERE, you generally cannot use aggregate functions directly like:

SUM()
AVG()
COUNT()
MAX()
MIN()

because WHERE executes before grouping and aggregation.

X Wrong
SELECT Department, AVG(Salary)
FROM Employees
WHERE AVG(Salary) > 50000
GROUP BY Department;

CORRECT WAY
SELECT Department, AVG(Salary)
FROM Employees
GROUP BY Department
HAVING AVG(Salary) > 50000;

Aggregate functions CAN be used inside subqueries in WHERE.
SELECT *
FROM Employees
WHERE Salary > (
    SELECT AVG(Salary)
    FROM Employees
);
*/

select name, salary
from employees
where salary = (
	select distinct salary
	from employees
	order by salary desc
	limit 1 offset 1
);

-- Use:
-- = when one value comes
-- IN when multiple rows come

SELECT * from employees
where department IN (SELECT department
from employees
where salary>60000);








-- WINDOW FUNCTIONS

-- Window functions perform calculations across rows WITHOUT grouping them into one single row.
-- PARTITION BY: It divides the data into groups using PARTITION BY.
-- ORDER BY: It specifies the order of rows within each group using ORDER BY.

/*
Syntax:

SELECT column_name1, 
       window_function(column_name2) 
       OVER ([PARTITION BY column_name3] [ORDER BY column_name4]) AS new_column
FROM table_name;
*/
show databases;
use windows;
CREATE TABLE Employees (
    EmployeeID INT,
    EmpName VARCHAR(50),
    Department VARCHAR(50),
    Salary INT
);
INSERT INTO Employees
VALUES
(1, 'Emma', 'HR', 50000),
(2, 'Daniel', 'IT', 60000),
(3, 'Sophia', 'Finance', 55000),
(4, 'John', 'IT', 70000),
(5, 'Mia', 'HR', 52000),
(6, 'Ryan', 'Finance', 58000),
(7, 'Chris', 'IT', 65000);


SELECT * FROM Employees;

-- avg, Find average salary department-wise

select empname, department, salary,
avg(salary) over(partition by department) as avg_salary
from employees;

-- IT department rows become one partition and similarly others, avg of IT : 60k+70K+65k/3=65k

-- sum, department total

select empname, department, salary,
sum(salary) over(partition by department) as totaldeptsalary
from employees;

-- count, Count employees in each department

select empname, department, 
count(*) over(partition by department) as totalemployees
from employees;

-- RANK
/*
Goal of RANK()
We want to know:
“Who has the highest salary?”
 “Who is 1st, 2nd, 3rd?”

RANK()
If two people tie,
 next rank is skipped.
1, 1, 3
*/

select empname, salary,
rank() over(order by salary desc) as Ranking
from employees;

-- using partition by

update employees
set salary = 65000 
where employeeid=7;
select * from employees;

update employees
set salary = 65000 
where employeeid=2;
select * from employees;

insert into employees values(8,'Kunj','IT',70000);

select empname, salary,department,
rank() over(partition by department order by salary desc) as Ranking
from employees;

/*
John   70000 -> Rank 1
Kunj   70000 -> Rank 1
Chris  65000 -> Rank 3
Daniel 60000 -> Rank 4

John and Kunj both have same salary.
So both get Rank 1.
After tie, SQL skips Rank 2 and directly gives Rank 3 to Chris.
This is how RANK() works.

Easy Memory Trick:
Think like sports competition 🏆

2 people got Gold medal -> both Rank 1
Next person gets Bronze -> Rank 3

Rank 2 skipped.
*/

-- DENSE RANK

/*
DENSE_RANK()
If two people tie,
 next rank continues normally.
1, 1, 2
*/
select empname, salary, department,
dense_rank() over(order by salary desc) as denseRanking
from employees;

insert into employees values(9,'Jainam','Finance',55000);

-- using partition by

select empname, salary, department,
dense_rank() over(partition by department order by salary desc) as denseRanking
from employees;

/*
John   -> 1
Kunj   -> 1
Chris  -> 2
Daniel -> 3

In DENSE_RANK():

✅ Same salary → same rank
✅ But NO rank is skipped
*/

-- ROW NUMBER

/*
What does ROW_NUMBER() do?
It gives a unique number to every row.
Even if salaries are same,
 it will still give different numbers.

ROW_NUMBER()
 does NOT care about ties.
It simply says:
“You are first row, second row, third row…”
*/

select empname, department, salary,
row_number() over(partition by department order by salary desc) as RowNum
from employees;

/*
| Function     | Duplicate Salary Handling |
| ------------ | ------------------------- |
| ROW_NUMBER() | Always unique numbers     |
| RANK()       | Same rank + skips next    |
| DENSE_RANK() | Same rank + no skipping   |

*/

/*
LAG() and LEAD() are actually very simple.
Think like this:

LAG() → look backward
LEAD() → look forward
They help compare rows with previous or next rows.
*/

-- LAG(), Example: What was the previous employee’s salary?”
-- First row becomes NULL because nothing exists before it.

SELECT EmpName, Salary,
LAG(Salary) OVER(ORDER BY EmployeeID) AS PreviousSalary
FROM Employees;

-- LEAD(), What is the next employee’s salary?
-- Last row gets NULL because no row exists after it.

SELECT EmpName, Salary,
LEAD(Salary) OVER(ORDER BY EmployeeID) AS NextSalary
FROM Employees;

-- Find highest salary employee from each department

/*
how to think
1. Divide departments
2. Sort salaries descending
3. Give numbering
4. Pick number 1
*/

select * from
(
	select empname, department, salary,
    row_number() over(partition by department order by salary desc) as rn
    from employees
) as temp
where rn=1;

-- what it will do ke 1st it'll divide all the department
-- then it'll arrange i in descending order
-- now using rank_number() it'll assign number=1, to highest salary of that department
-- now we've to just fetch that number=1 values
-- OR
/*
using GROUP BY
SELECT Department, MAX(Salary)
FROM Employees
GROUP BY Department;

But this only gives:
department
highest salary
NOT employee name.
*/

-- Q) Find average salary by department

select empname, department, salary,
avg(salary) over(partition by department) as avg_sal
from employees;

-- Rank employees by salary
select empname, department, salary,
dense_rank() over(order by salary desc) as Rank_by_Salary
from employees;

-- Find second highest salary employee
select * from
(
select empname, department, salary,
dense_rank() over(order by salary desc) as rn
from employees
) as temp 
where rn=2;
-- here we use dense rank because duplicate salary also exist


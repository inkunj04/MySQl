-- like
-- like operator is used in where clause to search for a specified pattern in a column
-- The percent sign (%) represents zero, one, or multiple characters
-- The underscore sign (_) represents one, single character

use employees;
show tables;
select * from employees;

select * from employees where empname like 'a%';
-- find any values that start with 'a'

alter table employees
rename column Name to EmpName;

select * from employees where empname like '%a';
-- find any values that ends with 'a'

select * from employees where empname like '%ai%';
-- find any values that have 'ai' in any position

select * from employees where empname like '_a%';
-- finds any values that have "a" in the second position

select * from employees where empname like 'd_%';
-- finds any values that start with 'd' and are atleast 2 characters in length, for 3 characters 'd__%' -> 2 underscores

select * from employees where empname like 'd%l';
-- finds any values that start with 'd' and ends with 'l'

-- IN
-- filters results based on list of values in where clause

select * from employees where employeeid in (1,2);

-- Find employees from HR and Finance
select * from employees where department in ('hr','finance');

-- Find employees whose salary is either 50000 or 60000
select * from employees where salary in (50000,60000);

-- Find employee names Emma and Sophia
select * from employees where empname in ('emma','sophia');

-- Opposite of IN -> Not insert

-- Employees not in IT
select * from employees where department not in ('IT');


-- BETWEEN -> used for ranges
-- Inclusive -> start and end both included

-- Employees with salary between 50000 and 55000
select * from employees where salary between 50000 and 55000;

-- Salaries NOT between 50000 and 55000
SELECT * FROM Employees WHERE Salary NOT BETWEEN 50000 AND 55000;

-- IS NULL

insert into employees values (4,'John',NULL,NULL);

-- Find employees whose department is NULL
select * from employees where department is NULL;

-- Find employees whose department is NOT NULL
select * from employees where department is not null;

-- Find employees whose salary is NULL
select * from employees where salary is null;

-- Q1) Employees from HR or IT with salary between 50000 and 60000

select * from employees where department in ('IT','HR') and salary between 50000 and 60000;

-- Q2) Employees whose department is not NULL and salary greater than 50000

select * from employees where department is not null and salary > 50000;











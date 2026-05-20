-- UPDATE

create database employees;
use employees;

CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY,
    Name VARCHAR(50),
    Department VARCHAR(50),
    Salary INT
);

INSERT INTO Employees (EmployeeID, Name, Department, Salary)
VALUES
(1, 'Emma', 'HR', 50000),
(2, 'Daniel', 'IT', 60000),
(3, 'Sophia', 'Finance', 55000);

-- syntax: update table_name set colm1 = value1, colm2=value2 where condition;

select * from employees;

UPDATE Employees
SET Salary = 70000
WHERE Name = 'Daniel';

CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(50),
    LastName VARCHAR(50),
    Country VARCHAR(50),
    Age INT,
    Phone BIGINT
);

INSERT INTO Customers (CustomerID, CustomerName, LastName, Country, Age, Phone)
VALUES
(1, 'Ethan', 'Wilson', 'United States', 25, 2025550101),
(2, 'Isabella', 'Rossi', 'Italy', 25, 3201234567),
(3, 'Kenji', 'Sato', 'Japan', 26, 9012345678),
(4, 'Lukas', 'Schneider', 'Germany', 27, 1512345678),
(5, 'Amelie', 'Moreau', 'France', 24, 6123456789);

select * from customers;

update customers
set age=29
where customername='Isabella';

SELECT * FROM customers;

-- updating multiple columns

update customers
set customername='John',
Country='Spain'
where customerid=1;
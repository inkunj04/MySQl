-- aggregate function
create database aggregate;
use aggregate;
CREATE TABLE Employees (
    EmpID INT PRIMARY KEY,
    Name VARCHAR(50),
    Department VARCHAR(50),
    Salary INT,
    Age INT
);

INSERT INTO Employees (EmpID, Name, Department, Salary, Age)
VALUES
(1, 'Liam', 'IT', 60000, 24),
(2, 'Sophia', 'HR', 45000, 27),
(3, 'Mateo', 'IT', 70000, 26),
(4, 'Emma', 'Sales', 50000, 25),
(5, 'Noah', 'HR', 40000, 29),
(6, 'Olivia', 'IT', 80000, 30);

-- count rows
select count(*) as total_employees from employees;

-- sum
select sum(salary) as total_salary from employees;

-- avg
select avg(salary) as average_salary from employees;

-- max
select max(salary) as highest_salary from employees;

-- min
select min(salary) as lowest_salary from employees;

-- group by
select department, avg(salary)
from employees
group by department;


/*
SELECT Name, SUM(Salary) X wrong
FROM Employees; X wrong
*/
SELECT Department, SUM(Salary)
FROM Employees
GROUP BY Department;

-- where
select * from employees where salary>50000;

-- having
select department, avg(salary)
from employees
group by department
having avg(salary)>50000;

-- descending
select name, salary
from employees
order by salary desc;

-- with agg func
select department, avg(salary) as AvgSalary
from employees
group by department
order by AvgSalary desc;

/*
FORMULA

SELECT column, AGGREGATE_FUNCTION()
FROM table
WHERE condition
GROUP BY column
HAVING aggregate_condition
ORDER BY column;

*/

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerName VARCHAR(50),
    Product VARCHAR(50),
    Category VARCHAR(50),
    Amount INT,
    Quantity INT,
    City VARCHAR(50)
);

INSERT INTO Orders (OrderID, CustomerName, Product, Category, Amount, Quantity, City)
VALUES
(1, 'Liam', 'Laptop', 'Electronics', 70000, 1, 'London'),
(2, 'Sophia', 'Phone', 'Electronics', 45000, 2, 'Berlin'),
(3, 'Mateo', 'Shoes', 'Fashion', 5000, 3, 'Madrid'),
(4, 'Emma', 'Watch', 'Accessories', 12000, 1, 'Paris'),
(5, 'Noah', 'Tablet', 'Electronics', 30000, 2, 'Rome'),
(6, 'Olivia', 'Bag', 'Fashion', 4000, 2, 'Berlin'),
(7, 'James', 'Headphones', 'Electronics', 6000, 4, 'London'),
(8, 'Isabella', 'Jacket', 'Fashion', 8000, 1, 'Paris');

select * from orders;

-- Find the total sales amount of all orders
select sum(amount) as total_amount from orders; 

-- Find the average order amount category-wise.
select category, avg(amount) as Avg_Amount
from orders
group by category;

-- Count how many orders are placed in each city.
select city, count(*) as OrderPlaced
from orders
group by city;

-- Find the highest order amount in each category
select category, max(amount) as MaximumAmount
from orders
group by category;

-- Show categories where average amount is greater than 20000
select category, avg(amount) as average_amount
from orders
group by category
having avg(amount)>20000;

-- Find total quantity sold city-wise and sort it in descending order.
select City, sum(quantity) as Total_Quantity
from orders
group by city
order by Total_Quantity desc;

-- Show cities having more than 1 order
select city, count(*) as total_count
from orders
group by city
having total_count>1;

-- Find the minimum order amount in each category where minimum amount is greater than 5000.
select category, min(amount) as Minimum_Amount
from orders
group by category
having Minimum_Amount>5000;

-- Display top 2 categories having highest average sales amount.
select category, avg(amount) as Highest_Average
from orders
group by category
order by Highest_Average desc
limit 2;

-- Advanced Mixed Practice Questions
-- Find category-wise average order amount for orders where quantity is greater than 1, and display only categories whose average amount is greater than 10000.

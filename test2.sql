-- WINDOW Function revision

use windows;
CREATE TABLE EmployeeSales (
    EmpID INT,
    EmpName VARCHAR(50),
    Department VARCHAR(50),
    City VARCHAR(50),
    SaleDate DATE,
    SalesAmount INT
);

INSERT INTO EmployeeSales
VALUES
(1, 'Emma', 'HR', 'Mumbai', '2024-01-01', 5000),
(2, 'Daniel', 'IT', 'Delhi', '2024-01-01', 7000),
(3, 'Sophia', 'Finance', 'Mumbai', '2024-01-01', 6500),
(4, 'John', 'IT', 'Hyderabad', '2024-01-02', 9000),
(5, 'Mia', 'HR', 'Delhi', '2024-01-02', 5200),
(6, 'Ryan', 'Finance', 'Mumbai', '2024-01-02', 8000),
(7, 'Chris', 'IT', 'Delhi', '2024-01-03', 7000),
(8, 'Olivia', 'HR', 'Mumbai', '2024-01-03', 5200),
(9, 'Noah', 'Finance', 'Hyderabad', '2024-01-03', 9500),
(10, 'Lucas', 'IT', 'Mumbai', '2024-01-04', 6000),
(11, 'Ava', 'HR', 'Delhi', '2024-01-04', 4800),
(12, 'Ethan', 'Finance', 'Hyderabad', '2024-01-04', 9500),
(13, 'Liam', 'IT', 'Mumbai', '2024-01-05', 8500),
(14, 'Isabella', 'HR', 'Hyderabad', '2024-01-05', 7200),
(15, 'James', 'Finance', 'Delhi', '2024-01-05', 8800);

select * from employeesales;

-- Q1) Find the employee with highest SalesAmount in each Department

select * from (
select empname, department, salesamount,
dense_rank() over(partition by department order by salesamount) as rn
from employeesales
) as temp
where rn=1;

-- Q2) Find the employee with second highest SalesAmount in each City

select * from (
	select empname, city, salesamount,
    dense_rank() over(partition by city order by salesamount desc) as rn
    from employeesales
) as temp
where rn=2;

-- Q3) Rank employees within each Department based on SalesAmount

select empname, department, salesamount,
dense_rank() over(partition by department order by salesamount desc) as Ranking
from employeesales;

-- Q4) Find top 3 employees from each Department based on SalesAmount

select * from
(
select empname, department, salesamount,
dense_rank() over(partition by department order by salesamount desc) as rn
from employeesales
) as temp
where rn<=3;

-- Q5) Find employees having same SalesAmount within the same City
select * from (

select empname, city, salesamount,
count(*) over(partition by city,salesamount) as cnt
from employeesales
) as temp
where cnt>1;

-- Q6) Find employee with lowest SalesAmount in each Department

select * from (
select empname, department, salesamount,
dense_rank() over(partition by department order by salesamount asc) as Lowest_Sales
from employeesales
) as temp
where lowest_sales=1;

-- Q7) Find latest SaleDate entry from each Department

select * from (
select empname, department, saledate,
row_number() over(partition by department order by saledate desc) as rn
from employeesales
) as temp
where rn=1;


-- Q8) Find first employee who made sale in each City

SELECT *
FROM (
    SELECT
    EmpName,
    City,
    SaleDate,
    ROW_NUMBER() OVER(
        PARTITION BY City
        ORDER BY SaleDate ASC
    ) AS rn
    FROM EmployeeSales
) AS temp
WHERE rn = 1;

-- Q9) Find total SalesAmount department-wise while keeping all rows

select distinct department, 
sum(salesamount) over (partition by department) as Total_Sales
from employeesales;

-- OR

SELECT Department, SUM(SalesAmount) AS Total_Sales
FROM EmployeeSales
GROUP BY Department;

-- Q10) Find average SalesAmount city-wise for every employee

select empname, city, salesamount,
avg(salesamount) over(partition by city) as Average_Sales
from employeesales;

-- Q11) Find maximum SalesAmount within each Department for every row

select distinct department,
max(SalesAmount) over(partition by department) as Maximum
from employeesales;

-- Q12) Find minimum SalesAmount within each City for every row

select distinct department,
min(SalesAmount) over(partition by department) as Minimum
from employeesales;

-- Q13) Show running total of SalesAmount ordered by SaleDate

-- Q14) Find difference between employee SalesAmount and department average SalesAmount

select department,salesamount, 
avg(salesamount) over (partition by department) as Avg_Sales
from employeesales;

-- Q15) Find employees whose SalesAmount is greater than department average

SELECT * FROM (
    SELECT EmpName, Department, SalesAmount,
    AVG(SalesAmount) OVER( PARTITION BY Department) AS Avg_Sales
    FROM EmployeeSales
) AS temp
WHERE SalesAmount > Avg_Sales;






















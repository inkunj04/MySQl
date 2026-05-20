create database test;
use test;

CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(50),
    City VARCHAR(50)
);

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    ProductName VARCHAR(50),
    Category VARCHAR(50),
    Amount INT,
    Quantity INT,
    OrderDate DATE,
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

CREATE TABLE Payments (
    PaymentID INT PRIMARY KEY,
    OrderID INT,
    PaymentMode VARCHAR(30),
    PaymentAmount INT,
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID)
);

INSERT INTO Customers
VALUES
(1, 'Liam', 'London'),
(2, 'Sophia', 'Berlin'),
(3, 'Mateo', 'Madrid'),
(4, 'Emma', 'Paris'),
(5, 'Noah', 'Rome'),
(6, 'Olivia', 'Berlin'),
(7, 'James', 'London');

INSERT INTO Orders
VALUES
(101, 1, 'Laptop', 'Electronics', 70000, 1, '2025-01-10'),
(102, 2, 'Phone', 'Electronics', 50000, 2, '2025-01-12'),
(103, 3, 'Shoes', 'Fashion', 6000, 3, '2025-01-15'),
(104, 1, 'Headphones', 'Electronics', 8000, 2, '2025-01-18'),
(105, 4, 'Watch', 'Accessories', 15000, 1, '2025-01-20'),
(106, 5, 'Tablet', 'Electronics', 30000, 1, '2025-01-25'),
(107, 2, 'Bag', 'Fashion', 4000, 2, '2025-01-28'),
(108, 6, 'Jacket', 'Fashion', 9000, 1, '2025-02-01');

INSERT INTO Payments
VALUES
(201, 101, 'Credit Card', 70000),
(202, 102, 'UPI', 50000),
(203, 103, 'Cash', 6000),
(204, 104, 'UPI', 8000),
(205, 105, 'Debit Card', 15000),
(206, 106, 'Credit Card', 30000);

-- Q1) Display customer names along with their ordered product names.

select customers.customername, orders.productname
from customers
join orders on
customers.customerid=orders.customerid;

-- Q2) Show all customers and their orders including customers who have not placed any order.

select customers.customername, orders.productname
from customers
left join orders on
customers.customerid=orders.customerid;

-- Q3) Display all orders and payment modes including orders where payment is not done.

select orders.*, payments.orderid
from orders
left join payments on
orders.orderid=payments.orderid;

-- Q4) Find customers who have never made any order.

select customers.customerid,customers.customername, orders.orderid
from orders
right join customers on
customers.customerid=orders.orderid;

-- Q5) Find category-wise average order amount

select * from orders;

select orders.category, avg(amount) as Average_Amount
from orders
group by category;

-- Q6) Display categories where average order amount is greater than 20000.

select orders.category, avg(amount) as Average_Amount
from orders
group by category
having Average_Amount>20000;

-- Q7) Count how many orders are placed city-wise.

select customers.city, count(*) as City_wise_count
from customers
group by city;

-- Q8) Find the highest order amount in each category and sort it in descending order.

select orders.category, max(amount) as Highest_Order 
from orders
group by category
order by Highest_Order desc;

-- Q9) Display top 3 highest order amounts.

select amount
from orders
order by amount desc
limit 3;

-- Q10) Find the second highest order amount.

select max(amount) from orders
where amount < (select max(amount) from orders);

-- Q11) Find the third highest order amount using LIMIT and OFFSET

select distinct amount 
from orders
order by amount desc
limit 1 offset 3;

-- Q12) Find customers whose order amount is greater than average order amount.

select avg(amount) from orders;

select * from orders
where amount > (select avg(amount) from orders);











































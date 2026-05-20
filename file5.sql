-- left join
CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(50),
    City VARCHAR(50)
);

INSERT INTO Customers (CustomerID, CustomerName, City)
VALUES
(1, 'Liam', 'London'),
(2, 'Sophia', 'Berlin'),
(3, 'Mateo', 'Madrid'),
(4, 'Emma', 'Paris'),
(5, 'Noah', 'Rome');

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    Product VARCHAR(50),
    Amount INT,
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

INSERT INTO Orders (OrderID, CustomerID, Product, Amount)
VALUES
(101, 1, 'Laptop', 70000),
(102, 2, 'Phone', 30000),
(103, 3, 'Headphones', 5000);

-- Display all customers along with their ordered products
select customers.customername, orders.product
from customers
left join orders
on
customers.customerid=orders.customerid;

-- Show all customers and their order amounts. Customers without orders should also appear
select customers.customername, orders.amount
from customers
left join orders
on
customers.customerid=orders.customerid;



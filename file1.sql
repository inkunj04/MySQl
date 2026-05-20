create database customer; 
use customer;

create table Customer(
	CustomerID int primary key,
    firstName char(20),
    lastName char(20),
    Country char(20),
    Age int,
    Phone varchar(20)
);
insert into Customer values
(1, 'Liam', 'Smith', 'USA', 23, 'xxxxxxxxxx'),
(2, 'Sophia', 'Miller', 'USA', 21, 'xxxxxxxxxx'),
(3, 'Akira', 'Tanaka', 'Japan', 24, 'xxxxxxxxxx'),
(4, 'Carlos', 'Hernandez', 'USA', 21, 'xxxxxxxxxx'),
(5, 'Isabella', 'Rossi', 'Italy', 22, 'xxxxxxxxxx');

Select CustomerID, firstName from Customer;
-- column1, column2: columns you want to retrieve
select firstName, lastName from customer;

-- select with where
select firstName from customer where age=21;

-- select with group by
select Country, count(*) as customer_count
from customer
group by Country;

-- select with distinct
select distinct Country
from customer;

-- select with having
select country, count(*) as customer_count
from customer
group by country
having count(*)>=2;

-- select with order by
select * from customer order by Age desc;
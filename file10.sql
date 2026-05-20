-- SET OPERATIONS

show databases;

create database set_operations;
use set_operations;

-- UNION -> combines the results sets of two or more select queries into a single result set
-- it removes duplicates by default, meaning if there are identical rows in result sets, 
-- only one instance of each row will appear in final result

create table customers(
	customerid int primary key,
    customername char(50)
);

create table suppliers(
	supplierid int primary key,
    suppliername varchar(50)
);

insert into customers values
(1,'Alice'),
(2,'Bob');

insert into suppliers values
(101,'SupplierA'),
(102,'SupplierB');

-- union query
select customername from customers
union
select suppliername from suppliers;

insert into suppliers values(103,'SupplierB');
insert into suppliers values(104,'SupplierA');
insert into customers values(3,'Bob');
insert into customers values(4,'Yuss');

-- UNION All
-- UNION ALL operators performs the same function as the union of but does not removes duplicates from result set,
-- it simply concatenates all rows from diff result sets

select customername from customers
union all
select suppliername from suppliers;
























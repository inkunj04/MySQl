-- count

show databases;
create database department;
use department;

create table employee(
	empID int primary key,
    name varchar(30),
    department varchar(30)
);

insert into employee values
(101,"John","Sales"),
(102,"Emily","HR"),
(103,"Michael","Sales");

select * from employee;

select count(*) as total_employee from employee;
select count(distinct department) as UniqueDepartments from employee;

select department, count(*) as total_dept
from employee
group by department;









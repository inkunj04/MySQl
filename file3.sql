-- DELETE
use employees;
CREATE TABLE Emp (
    id INT PRIMARY KEY,
    name VARCHAR(50),
    email VARCHAR(100),
    department VARCHAR(50)
);

INSERT INTO Emp (id, name, email, department)
VALUES
(1, 'Michael', 'michael23@gmail.com', 'Development'),
(2, 'Daniel', 'daniel_dagger@yahoo.com', 'HR'),
(3, 'Sophia', 'sophia.dragon@gmail.com', 'Sales'),
(4, 'Ethan', 'ethan.msvv@hotmail.com', 'IT'),
(5, 'Olivia', 'olivia.sunny@gmail.com', 'Quality Assurance'),
(6, 'James', 'james.shukla@yahoo.com', 'IT'),
(7, 'Lucas', 'lucas.uzumaki@konoha.com', 'Development');

delete from emp
where id=5;

delete from emp
where name='Ethan';

-- multiple deletion
delete from emp
where department='Development';

-- delete all records from a table
-- delete from emp;

-- if needed you can rollback the deletion
-- rollback;
-- The ROLLBACK command will undo the changes made by the DELETE statement
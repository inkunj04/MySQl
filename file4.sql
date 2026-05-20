-- inner join/join
create database join1;
use join1;

create table student(
	roll_no int primary key,
    name varchar(50),
    address varchar(50),
    age int
);
INSERT INTO Student (ROLL_NO, Name, Address, Age)
VALUES
(1, 'Liam', 'London', 18),
(2, 'Sofia', 'Berlin', 19),
(3, 'Mateo', 'Madrid', 20),
(4, 'Emma', 'Paris', 21),
(5, 'Noah', 'Rome', 24);

create table studentcourse(
	course_id int,
    roll_no int,
    foreign key (roll_no) references student(roll_no)
);

INSERT INTO StudentCourse (COURSE_ID, ROLL_NO)
VALUES
(1, 1),
(2, 2),
(3, 3),
(6, 7);

SELECT StudentCourse.COURSE_ID, Student.NAME, Student.AGE 
FROM Student 
INNER JOIN StudentCourse 
ON Student.ROLL_NO = StudentCourse.ROLL_NO;

-- Display the Name, Address, and COURSE_ID of students who are enrolled in courses
select student.name, student.address, studentcourse.course_id
from student
join studentcourse
on
student.roll_no=studentcourse.roll_no;

-- Write a query to show only those students whose ROLL_NO exists in both Student and StudentCourse tables.

select student.name, student.roll_no
from student
join studentcourse
on
student.roll_no=studentcourse.roll_no;

-- Retrieve student names along with their course IDs where the student's age is greater than 18

SELECT Student.Name, StudentCourse.COURSE_ID
FROM Student
INNER JOIN StudentCourse
ON Student.ROLL_NO = StudentCourse.ROLL_NO
WHERE Student.Age > 18;

-- Display all student details and their corresponding COURSE_ID for students enrolled in courses with COURSE_IDless than 3
SELECT Student.*, StudentCourse.COURSE_ID
FROM Student
INNER JOIN StudentCourse
ON Student.ROLL_NO = StudentCourse.ROLL_NO
WHERE StudentCourse.COURSE_ID < 3;

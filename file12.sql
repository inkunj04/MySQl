-- ALTER

create database filer;
use filer;

CREATE TABLE Movies (
    MovieID INT,
    Title VARCHAR(50),
    Genre VARCHAR(30),
    Rating DECIMAL(3,1)
);

INSERT INTO Movies
VALUES
(1, 'Dark Zone', 'Thriller', 8.9),
(2, 'Spy Hunt', 'Action', 8.5),
(3, 'Laugh House', 'Comedy', 7.8);

select * from movies;

-- ALTER TABLE is used to: change structure of existing table
/*
add column
remove column
rename column
modify datatype
rename table
*/

alter table movies
add releaseyear int;

select * from movies;

-- add multiple columns
alter table movies
add views_million int,
add language varchar(20);

-- modify column

-- inc. title size
alter table movies
modify title varchar(100);

-- rename column
-- rating to imdb_rating
alter table moveis
rename column rating to imdb_rating;

-- drop column

alter table movies
drop column language;

-- rename table

alter table movies
rename to webseries;

-- truncate: deletes all rows BUT keeps table structure
TRUNCATE TABLE webseries;
select * from webseries;




















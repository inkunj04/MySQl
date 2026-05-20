create database test3;
use test3;

create table ott_platform(
	platformid int primary key,
    platformname varchar(50),
    subscriptiontype varchar(50)
);
create table webseries(
	seriesid int primary key,
    title varchar(100),
    genre varchar(50),
    platformid int,
    releaseyear int,
    rating decimal(3,1),
    view_million int,
    foreign key (platformid) references ott_platform (platformid)
);
rename table ott_platform to ott_platforms;

INSERT INTO OTT_Platforms VALUES
(1, 'Netflix', 'Premium'),
(2, 'Amazon Prime', 'Standard'),
(3, 'Disney Hotstar', 'Premium'),
(4, 'Sony LIV', 'Basic');

INSERT INTO WebSeries VALUES
(101, 'Dark Zone', 'Thriller', 1, 2022, 8.9, 550),
(102, 'Money Heist India', 'Crime', 1, 2021, 9.1, 720),
(103, 'Campus Diaries', 'Drama', 2, 2023, 7.8, 310),
(104, 'Kingdom Wars', 'Fantasy', 3, 2022, 8.5, 610),
(105, 'Laugh Out Loud', 'Comedy', 2, 2021, 7.2, 280),
(106, 'Spy Hunt', 'Action', 1, 2023, 8.7, 640),
(107, 'The Last Empire', 'History', 3, 2020, 8.1, 420),
(108, 'Crime Files', 'Crime', 4, 2022, 8.4, 390),
(109, 'Mystic Town', 'Fantasy', 2, 2023, 8.0, 460),
(110, 'Street Legends', 'Action', 4, 2021, 7.9, 350),
(111, 'Royal Blood', 'Drama', 3, 2023, 8.6, 590),
(112, 'Hidden Truth', 'Thriller', 1, 2020, 8.3, 430);

select * from webseries;

-- Q1) Show all web series along with their platform names

select webseries.title, ott_platforms.platformname 
from ott_platforms
inner join webseries on
ott_platforms.platformid=webseries.platformid;

-- Q2) Show web series that are available on Netflix

select webseries.title, ott_platforms.platformname 
from ott_platforms
inner join webseries on
ott_platforms.platformid=webseries.platformid
where platformname='Netflix';

-- Q3) Show all platforms even if no series exists on them

select webseries.title, ott_platforms.platformname
from ott_platforms
left join webseries on
ott_platforms.platformid=webseries.platformid;

-- Q4) Show all web series even if platform details are missing

select webseries.title, ott_platforms.platformname
from webseries
right join ott_platforms on
webseries.platformid=ott_platforms.platformid;

-- Q5) Find total Views_Million genre-wise

select * from webseries;

select distinct title, genre,
sum(view_million) over(partition by genre) as Total_Views
from webseries;

-- Q6) Find genres having total views greater than 900 million

select genre, sum(view_million) as total
from webseries
group by genre
having total>900;

-- Q7) Show top 3 highest rated series overall

select * from (
select title, rating,
row_number() over(order by rating desc) as Top_3
from webseries
) as temp
where top_3<=3;

-- Q8) Find highest rated web series from each genre

select title, genre, rating,
max(rating) over(partition by genre order by rating desc) as Highest_Rated
from webseries;

-- Q9) Find second highest rated web series from each genre

select * from (
select title, rating, genre,
row_number() over(partition by genre order by rating desc) as Second_Highest
from webseries
) as temp
where second_highest=2;

-- Q10) Find all web series sharing highest rating within each genre

select * from (
select title,rating, genre,
dense_rank() over(partition by rating order by rating desc) as Same_Highly_Rated
from webseries
) as temp
where Same_Highly_Rated=1;

-- Q11) Find latest released series from each platform

SELECT * FROM (
SELECT Title, PlatformID, ReleaseYear,
ROW_NUMBER() OVER(PARTITION BY PlatformID ORDER BY ReleaseYear DESC) AS rn
FROM WebSeries
) AS temp
WHERE rn = 1;

-- Q12) Find first released series from each genre

select * from
(
	select title, genre, releaseyear,
    row_number() over(partition by genre order by releaseyear asc) as rn
    from webseries
) as temp
where rn=1;

-- Q13) Show running total of Views_Million ordered by ReleaseYear

select title, releaseyear,
sum(view_million) over(order by releaseyear desc) as Running_Total
from webseries;

-- Q14) Find difference between current series rating and previous series rating

select title, rating,
lag(rating) over(order by platformid) as Previous_Rating
from webseries;

-- Q15) Show next series views using current row

select title, rating,
lead(rating) over(order by platformid) as Next_Rating
from webseries;

-- Q16) Find series whose rating is greater than genre average rating

select title,rating from webseries
where rating > (select avg(rating) as Average_Rating from webseries);

-- Q17) Find average views platform-wise while keeping all rows

select platformid, title, 
avg(view_million) over(partition by platformid) as Average_Views
from webseries;

-- Q18) Find genres where multiple series have same rating



-- Q19) Show top 2 most viewed series from each platform

select * from (
select platformid, title, rating ,
dense_rank() over(partition by platformid order by rating desc) as rn
from webseries
) as temp
where rn<=2;

-- Q20) Update rating of 'Campus Diaries' to 8.2

update webseries
set rating=8.2
where title ='Campus Diaries';
select * from webseries;

-- Q21) Increase Views_Million by 50 for all Action genre series

update webseries
set view_million = view_million + 50
where genre ='Action';
select * from webseries;

-- Q22) Show unique genres available across all platforms

select distinct genre
from webseries;

-- Q23) Combine Action and Crime series names into one result using set operators.
select title, genre from webseries where genre='Action'
union
select title,genre from webseries where genre='Crime';

-- Q24) Skip first 3 highest viewed series and show next 4 series

select * from webseries
order by view_million desc
limit 4 offset 3;


-- GROUP BY, having and all questions

-- Q1) Find total Views_Million genre-wise

select genre, sum(view_million) as total_views
from webseries
group by genre;

-- Q2) Find genres having total views greater than 900 million

select genre, sum(view_million) as total_views
from webseries
group by genre
having total_views>900;

-- Q3) Find average rating platform-wise

select platformid, avg(rating) as Average_Rating
from webseries
group by platformid;

-- Q4) Show all series ordered by Rating descending and ReleaseYear ascending

select * from webseries
order by rating desc, releaseyear asc;



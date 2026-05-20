create database finaltest;
use finaltest;

create table streamingplatform(
	platformid int primary key,
    platformname varchar(50),
    subscriptiontype varchar(20)
);

create table contentcreators(
	creatorid int primary key,
    creatorname varchar(50),
    country varchar(30)
);

create table shows(
	showid int primary key,
    Title VARCHAR(100),
    Genre VARCHAR(30),
    PlatformID INT,
    CreatorID INT,
    ReleaseYear INT,
    Rating DECIMAL(3,1),
    WatchHours_Million INT,
    foreign key (platformid) references streamingplatform(platformid),
    foreign key (creatorid) references contentcreators(creatorid)
);

INSERT INTO StreamingPlatforms
VALUES
(1, 'Netflix', 'Premium'),
(2, 'Amazon Prime', 'Standard'),
(3, 'Disney Hotstar', 'Premium'),
(4, 'Sony LIV', 'Basic');


alter table streamingplatform rename streamingplatforms;

INSERT INTO ContentCreators
VALUES
(101, 'Arjun Mehta', 'India'),
(102, 'Sophia Reed', 'USA'),
(103, 'Liam Carter', 'UK'),
(104, 'Nina Verma', 'India'),
(105, 'David Kim', 'South Korea');

INSERT INTO Shows
VALUES
(1001, 'Dark Signal', 'Thriller', 1, 101, 2022, 8.9, 650),
(1002, 'Money Trap', 'Crime', 1, 102, 2021, 9.1, 780),
(1003, 'Campus Life', 'Drama', 2, 104, 2023, 7.9, 320),
(1004, 'Kingdom Rise', 'Fantasy', 3, 103, 2022, 8.5, 590),
(1005, 'Laugh Riot', 'Comedy', 2, 101, 2021, 7.3, 260),
(1006, 'Spy Masters', 'Action', 1, 105, 2023, 8.8, 710),
(1007, 'The Crowned War', 'History', 3, 103, 2020, 8.2, 430),
(1008, 'Crime Files', 'Crime', 4, 102, 2022, 8.4, 390),
(1009, 'Mystic Forest', 'Fantasy', 2, 105, 2023, 8.0, 470),
(1010, 'Street Warriors', 'Action', 4, 104, 2021, 7.8, 340),
(1011, 'Royal Secrets', 'Drama', 3, 101, 2023, 8.6, 610),
(1012, 'Hidden Truth', 'Thriller', 1, 102, 2020, 8.3, 440);


-- Q1) Find total WatchHours_Million genre-wise.

select * from shows;

select genre, watchhours_million,
sum(watchhours_million) over(partition by genre) as Total_Watch_Hours
from shows;

-- Q2) Find genres having total WatchHours_Million greater than 1000.

select genre, sum(watchhours_million) as total_watchhours
from shows
group by genre
having total_watchhours>1000; 

-- Q3) Show all shows ordered by Rating DESC and ReleaseYear ASC.

select title, rating, releaseyear from shows
order by rating desc, releaseyear asc;

-- Q4) Find top 3 highest watched shows overall.
select * from shows
order by watchhours_million desc
limit 3;

-- Q5) Find highest rated show from each genre

select * from (
	select title, genre, rating,
    row_number() over(partition by genre order by rating desc) as rn
    from shows
) as temp
where rn=1;

-- Q6) Find second highest rated show from each platform

select * from (
	select title, genre, rating,
    row_number() over(partition by genre order by rating desc) as rn
    from shows
) as temp
where rn=2;

-- Q7) Find all shows sharing highest rating within each genre.

select * from (
	select title, genre, rating,
    dense_rank() over(partition by genre order by rating desc) as rn
    from shows
) as temp
where rn=1;

-- Q8) Find shows whose rating is greater than genre average rating

select * from shows where rating > (select avg(rating) from shows);

-- Q9) Find difference between current show rating and previous show rating.

select title, rating,
lag(rating) over(order by rating desc) as previous
from shows;

CREATE TABLE Airlines (
    AirlineID INT PRIMARY KEY,
    AirlineName VARCHAR(50),
    Country VARCHAR(30)
);
CREATE TABLE Flights (
    FlightID INT PRIMARY KEY,
    FlightName VARCHAR(100),
    SourceCity VARCHAR(30),
    DestinationCity VARCHAR(30),
    AirlineID INT,
    TravelYear INT,
    TicketPrice INT,
    Passengers INT,
    FOREIGN KEY (AirlineID) REFERENCES Airlines(AirlineID)
);
INSERT INTO Airlines
VALUES
(1, 'IndiGo', 'India'),
(2, 'Air India', 'India'),
(3, 'Emirates', 'UAE'),
(4, 'Qatar Airways', 'Qatar');

INSERT INTO Flights
VALUES
(101, 'Sky Express', 'Delhi', 'Dubai', 3, 2023, 45000, 320),
(102, 'Royal Wings', 'Mumbai', 'London', 4, 2022, 62000, 280),
(103, 'Desert Air', 'Delhi', 'Doha', 4, 2023, 40000, 350),
(104, 'Cloud Rider', 'Bangalore', 'Singapore', 1, 2021, 30000, 410),
(105, 'Ocean Fly', 'Mumbai', 'Dubai', 3, 2022, 47000, 290),
(106, 'Star Route', 'Delhi', 'London', 2, 2023, 68000, 260),
(107, 'Dream Jet', 'Chennai', 'Dubai', 1, 2022, 38000, 390),
(108, 'Night Flyer', 'Delhi', 'Singapore', 2, 2021, 35000, 370),
(109, 'Golden Air', 'Mumbai', 'Doha', 4, 2023, 42000, 340),
(110, 'Urban Sky', 'Bangalore', 'London', 3, 2022, 71000, 240);

select * from flights;
-- Q1) Find total Passengers destination-wise

SELECT DestinationCity, SUM(Passengers) AS Total_Passengers
FROM Flights
GROUP BY DestinationCity;

-- Q2) Find destination cities having total passengers greater than 600

select destinationcity, sum(passengers) as Total_Passengers
from flights
group by destinationcity
having total_passengers>600;

-- Q3) Show all flights ordered by TicketPrice descending and Passengers ascending.

select flightname, ticketprice, passengers
from flights
order by ticketprice desc, passengers;

-- Q4) Find top 3 highest TicketPrice flights overall.

select distinct ticketprice from flights
order by ticketprice desc
limit 3;

-- Q5) Find highest TicketPrice flight from each destination city.

select * from (
select ticketprice, destinationcity,
row_number() over(partition by destinationcity order by ticketprice desc) as rnk
from flights
) as temp
where rnk=1;

-- Q6) Find second highest Passenger count flight from each airline

select * from (
select flightname, ticketprice, destinationcity,
row_number() over(partition by destinationcity order by ticketprice desc) as rnk
from flights
) as temp
where rnk=2;

-- Q7) Find all flights sharing highest TicketPrice within each destination city.

-- Q8) Find flights whose TicketPrice is greater than destination average TicketPrice

select * from flights where ticketprice > (select avg(ticketprice) from flights);

-- JOINS

-- Q1) Show all flights along with their airline names

select flights.flightname, airlines.airlinename
from flights
join airlines on
flights.airlineid=airlines.airlineid;

-- Q2) Show all airlines even if no flights exist on them

select airlines.airlinename, flights.flightname
from airlines
join flights on
airlines.airlineid=flights.airlineid;


CREATE TABLE Restaurants (
    RestaurantID INT PRIMARY KEY,
    RestaurantName VARCHAR(50),
    City VARCHAR(30)
);

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerName VARCHAR(50),
    RestaurantID INT,
    FoodItem VARCHAR(50),
    Amount INT,
    OrderYear INT,
    FOREIGN KEY (RestaurantID) REFERENCES Restaurants(RestaurantID)
);

INSERT INTO Restaurants
VALUES
(1, 'Burger Hub', 'Ahmedabad'),
(2, 'Pizza Town', 'Mumbai'),
(3, 'Spice Villa', 'Delhi'),
(4, 'Sushi Point', 'Bangalore'),
(5, 'Taco Street', 'Pune');

INSERT INTO Orders
VALUES
(101, 'Rahul', 1, 'Burger', 450, 2023),
(102, 'Sneha', 2, 'Pizza', 700, 2022),
(103, 'Aman', 1, 'Fries', 250, 2023),
(104, 'Riya', 3, 'Paneer Tikka', 600, 2021),
(105, 'Karan', 2, 'Pasta', 550, 2023),
(106, 'Megha', 4, 'Sushi', 900, 2022),
(108, 'Anjali', 3, 'Biryani', 750, 2022),
(109, 'Priya', NULL, 'Salad', 300, 2021),
(110, 'Rohit', 5, 'Tacos', 500, 2023);

select * from orders;

-- Q1) Show all orders along with restaurant names.

select orders.fooditem, restaurants.restaurantname
from orders
join restaurants on
orders.restaurantid=restaurants.restaurantid;

-- Q2) Show all restaurants even if no orders exist on them

select restaurants.restaurantname, orders.fooditem
from restaurants
left join orders on
restaurants.restaurantid=orders.restaurantid;

-- Q3) Show all orders even if restaurant details are missing

select restaurants.restaurantname, orders.fooditem
from orders
left join restaurants on
orders.restaurantid=restaurants.restaurantid;

-- Q4) Find total order amount restaurant-wise

SELECT r.RestaurantName, SUM(o.Amount) AS Total_Order_Amount
FROM Restaurants r
INNER JOIN Orders o
ON r.RestaurantID = o.RestaurantID
GROUP BY r.RestaurantName;

-- Q5) Find restaurants having total order amount greater than 1000

SELECT r.RestaurantName, SUM(o.Amount) AS Total_Order_Amount
FROM Restaurants r
INNER JOIN Orders o
ON r.RestaurantID = o.RestaurantID
GROUP BY r.RestaurantName
HAVING SUM(o.Amount) > 1000;
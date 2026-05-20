create database movies;
use movies;

CREATE TABLE Movies (
    movie_id INT PRIMARY KEY,
    title VARCHAR(100),
    genre VARCHAR(50),
    release_year INT,
    rating DECIMAL(3,1),
    revenue_million DECIMAL(10,1),
    duration_min INT
);

INSERT INTO Movies (movie_id, title, genre, release_year, rating, revenue_million, duration_min)
VALUES
(1, 'Fast Fury', 'Action', 2020, 7.2, 450.5, 130),
(2, 'War Zone', 'Action', 2021, 8.1, 520.0, 140),
(3, 'Sky Strike', 'Action', 2019, 6.8, 300.2, 125),
(4, 'Last Stand', 'Action', 2022, 8.5, 610.4, 150),
(5, 'Mission Edge', 'Action', 2023, 7.9, 580.0, 145),
(6, 'Laugh Riot', 'Comedy', 2020, 6.5, 200.3, 110),
(7, 'Funny Bones', 'Comedy', 2021, 7.1, 240.5, 115),
(8, 'Comic Relief', 'Comedy', 2019, 6.9, 180.2, 105),
(9, 'Crazy Nights', 'Comedy', 2022, 7.8, 320.1, 120),
(10, 'LOL Life', 'Comedy', 2023, 8.0, 350.0, 125),
(11, 'Love Forever', 'Romance', 2020, 7.3, 210.4, 130),
(12, 'Heart Beats', 'Romance', 2021, 7.9, 260.5, 135),
(13, 'Eternal Us', 'Romance', 2019, 6.7, 190.0, 120),
(14, 'Broken Vows', 'Romance', 2022, 8.2, 300.8, 145),
(15, 'Soulmates', 'Romance', 2023, 8.5, 400.1, 150),
(16, 'Dark Night', 'Thriller', 2020, 8.1, 500.2, 140),
(17, 'Silent Fear', 'Thriller', 2021, 7.7, 420.0, 135),
(18, 'Hidden Truth', 'Thriller', 2019, 7.4, 350.6, 128),
(19, 'Final Clue', 'Thriller', 2022, 8.3, 580.7, 145),
(20, 'Unknown Caller', 'Thriller', 2023, 8.6, 620.3, 150),
(21, 'Galaxy Run', 'Sci-Fi', 2020, 7.5, 480.0, 150),
(22, 'Future Earth', 'Sci-Fi', 2021, 8.0, 530.4, 155),
(23, 'Time Warp', 'Sci-Fi', 2019, 7.2, 410.3, 145),
(24, 'Alien Code', 'Sci-Fi', 2022, 8.4, 670.2, 160),
(25, 'Star Mission', 'Sci-Fi', 2023, 8.7, 720.5, 170),
(26, 'The Hero', 'Drama', 2020, 7.1, 250.0, 130),
(27, 'Life Story', 'Drama', 2021, 7.8, 310.2, 140),
(28, 'Lost Dreams', 'Drama', 2019, 6.9, 200.5, 125),
(29, 'Hope Again', 'Drama', 2022, 8.1, 360.7, 145),
(30, 'Final Chapter', 'Drama', 2023, 8.4, 410.0, 150),
(31, 'Jungle Hunt', 'Adventure', 2020, 7.6, 470.3, 140),
(32, 'Treasure Path', 'Adventure', 2021, 8.0, 520.1, 145),
(33, 'Wild Escape', 'Adventure', 2019, 7.0, 390.4, 135),
(34, 'Ocean Quest', 'Adventure', 2022, 8.3, 610.6, 150),
(35, 'Mountain Call', 'Adventure', 2023, 8.5, 680.8, 160),
(36, 'Haunted House', 'Horror', 2020, 6.8, 280.5, 120),
(37, 'Nightmare', 'Horror', 2021, 7.4, 340.0, 125),
(38, 'Ghost Whisper', 'Horror', 2019, 6.5, 220.2, 115),
(39, 'The Curse', 'Horror', 2022, 7.9, 410.4, 130),
(40, 'Dead Silence', 'Horror', 2023, 8.2, 460.7, 135),
(41, 'Kingdom Rise', 'Fantasy', 2020, 7.7, 500.5, 150),
(42, 'Dragon Fire', 'Fantasy', 2021, 8.2, 620.0, 160),
(43, 'Magic Realm', 'Fantasy', 2019, 7.1, 430.6, 145),
(44, 'Mystic World', 'Fantasy', 2022, 8.5, 710.3, 170),
(45, 'The Last Wizard', 'Fantasy', 2023, 8.8, 800.1, 180),
(46, 'Street Racer', 'Action', 2020, 7.0, 390.4, 130),
(47, 'Battlefield', 'Action', 2021, 7.9, 550.2, 145),
(48, 'Speed Chase', 'Action', 2019, 6.6, 280.0, 120),
(49, 'Iron Force', 'Action', 2022, 8.3, 640.5, 155),
(50, 'Shadow Ops', 'Action', 2023, 8.6, 710.8, 165),
(51, 'Family Fun', 'Comedy', 2020, 6.9, 230.2, 110),
(52, 'Party Time', 'Comedy', 2021, 7.3, 290.5, 118),
(53, 'Office Chaos', 'Comedy', 2019, 6.8, 210.1, 108),
(54, 'Holiday Laughs', 'Comedy', 2022, 7.9, 360.4, 122),
(55, 'Wedding Crash', 'Comedy', 2023, 8.1, 390.0, 126),
(56, 'Forever Mine', 'Romance', 2020, 7.4, 220.3, 128),
(57, 'Love Signal', 'Romance', 2021, 8.0, 310.0, 138),
(58, 'Moonlight Kiss', 'Romance', 2019, 6.9, 180.6, 118),
(59, 'True Hearts', 'Romance', 2022, 8.3, 420.5, 148),
(60, 'Perfect Match', 'Romance', 2023, 8.6, 480.8, 152),
(61, 'Deep Secret', 'Thriller', 2020, 7.8, 450.2, 138),
(62, 'Cold Case', 'Thriller', 2021, 8.1, 520.4, 142),
(63, 'Mind Trap', 'Thriller', 2019, 7.2, 330.5, 126),
(64, 'Blackout', 'Thriller', 2022, 8.4, 610.7, 148),
(65, 'Final Witness', 'Thriller', 2023, 8.7, 700.0, 155),
(66, 'Space Wars', 'Sci-Fi', 2020, 7.9, 510.6, 158),
(67, 'Future Code', 'Sci-Fi', 2021, 8.3, 620.1, 162),
(68, 'Robot Age', 'Sci-Fi', 2019, 7.0, 390.8, 140),
(69, 'Quantum Leap', 'Sci-Fi', 2022, 8.6, 760.4, 175),
(70, 'Infinity Zone', 'Sci-Fi', 2023, 8.9, 850.9, 185),
(71, 'Broken Path', 'Drama', 2020, 7.2, 260.5, 132),
(72, 'Silent River', 'Drama', 2021, 7.9, 340.7, 142),
(73, 'Golden Days', 'Drama', 2019, 6.8, 210.3, 120),
(74, 'New Beginning', 'Drama', 2022, 8.2, 430.1, 148),
(75, 'Beyond Life', 'Drama', 2023, 8.5, 500.0, 155),
(76, 'Island Mystery', 'Adventure', 2020, 7.5, 460.4, 145),
(77, 'Hidden Cave', 'Adventure', 2021, 8.1, 550.2, 150),
(78, 'Forest Run', 'Adventure', 2019, 6.9, 370.5, 130),
(79, 'Desert Storm', 'Adventure', 2022, 8.4, 680.7, 160),
(80, 'Arctic Mission', 'Adventure', 2023, 8.7, 750.3, 170),
(81, 'Fear Room', 'Horror', 2020, 6.7, 260.0, 118),
(82, 'Dark Woods', 'Horror', 2021, 7.5, 350.4, 124),
(83, 'Evil Within', 'Horror', 2019, 6.4, 200.2, 112),
(84, 'Bloody Night', 'Horror', 2022, 8.0, 430.5, 132),
(85, 'Soul Hunter', 'Horror', 2023, 8.3, 490.8, 138),
(86, 'Magic Sword', 'Fantasy', 2020, 7.8, 520.3, 152),
(87, 'Ancient Power', 'Fantasy', 2021, 8.4, 680.1, 168),
(88, 'Hidden Kingdom', 'Fantasy', 2019, 7.0, 410.6, 144),
(89, 'Legend Reborn', 'Fantasy', 2022, 8.6, 790.5, 176),
(90, 'The Final Spell', 'Fantasy', 2023, 9.0, 900.0, 190),
(91, 'Rapid Fire', 'Action', 2020, 7.1, 420.0, 132),
(92, 'Elite Squad', 'Action', 2021, 8.0, 560.8, 148),
(93, 'Urban Battle', 'Action', 2019, 6.7, 290.4, 122),
(94, 'Code Red', 'Action', 2022, 8.4, 650.1, 158),
(95, 'Night Warriors', 'Action', 2023, 8.7, 740.5, 168),
(96, 'Happy Journey', 'Comedy', 2020, 6.8, 240.0, 112),
(97, 'Laugh Out Loud', 'Comedy', 2021, 7.5, 330.7, 120),
(98, 'Weekend Madness', 'Comedy', 2019, 6.6, 190.5, 106),
(99, 'Comic Nights', 'Comedy', 2022, 8.0, 410.4, 128),
(100, 'Fun Unlimited', 'Comedy', 2023, 8.3, 470.6, 132);

SELECT * FROM Movies;


-- Q1) Top 2 Movies Per Genre (by Rating)
select * from 
(
select title, genre,rating,
row_number() over(partition by genre order by rating desc) as rn
from movies
) as temp
where rn<=2;

-- Q2) Rank all movies within each genre by rating
select title, genre, rating,
rank() over(partition by genre order by rating desc) as Rank_All
from movies;

-- Q3) Get top 3 highest revenue movies per genre
select * from
(
select title, genre, revenue_million,
row_number() over(partition by genre order by revenue_million desc) as rn
from movies
) as temp
where rn<=3;

-- Q4) Find the lowest rated movie in each genre

select * from 
(
select title, genre, rating,
dense_rank() over(partition by genre order by rating asc) as rn
from movies
) as temp
where rn=1;

-- Q5) Find the 2nd highest rated movie in each genre

select * from 
(
select title, genre, rating,
dense_rank() over(partition by genre order by rating desc) as rn
from movies
) as temp
where rn=2;
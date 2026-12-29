-- SCRIPT: 07_Advanced_SQL_Window_Functions.sql
-- PURPOSE: Analyse restaurant rankings, rating comparisons and cumulative metrics using window functions

-- 1. Initial Window Function Exploration
-- Business problem: Rank restaurants within each city and compare their rating with the previous restaurant's rating.

SELECT
    RestaurantName,
    City,
    Rating,
    RANK() OVER (
        PARTITION BY City
        ORDER BY Rating DESC
    ) AS City_Rank,
    LAG(Rating) OVER (
        PARTITION BY City
        ORDER BY Rating DESC
    ) AS Previous_Rating
FROM zomato_dataset
WHERE Rating IS NOT NULL;


-- 2. Ranking Functions
-- Q1 — Find the top 3 highest-rated restaurants in each city using RANK().

WITH Ranked_Restaurants AS (
    SELECT
        RestaurantName,
        City,
        Rating,
        RANK() OVER (
            PARTITION BY City
            ORDER BY Rating DESC
        ) AS City_Rank
    FROM zomato_dataset
    WHERE Rating IS NOT NULL
)
SELECT
    RestaurantName,
    City,
    Rating,
    City_Rank
FROM Ranked_Restaurants
WHERE City_Rank <= 3
ORDER BY City, City_Rank;


-- Q2 — Find the highest-rated restaurant in each city, but return exactly one restaurant per city using ROW_NUMBER().

WITH Ranked AS (
    SELECT
        RestaurantName,
        City,
        Rating,
        ROW_NUMBER() OVER (
            PARTITION BY City
            ORDER BY Rating DESC
        ) AS Row_Num
    FROM zomato_dataset
    WHERE Rating IS NOT NULL
)
SELECT
    RestaurantName,
    City,
    Rating
FROM Ranked
WHERE Row_Num = 1
ORDER BY Rating DESC;


-- Q3 — Find the second-highest-rated restaurant in each city.
-- Use DENSE_RANK() this time.

WITH Ranked AS (
    SELECT
        RestaurantName,
        City,
        Rating,
        DENSE_RANK() OVER (
            PARTITION BY City
            ORDER BY Rating DESC
        ) AS City_Ranked
    FROM zomato_dataset
    WHERE Rating IS NOT NULL
)
SELECT
    RestaurantName,
    City,
    Rating
FROM Ranked
WHERE City_Ranked = 2
ORDER BY Rating DESC;


-- 3. LAG() — Comparing Previous Rows

-- Q4 — Compare restaurant ratings using LAG()
-- Business problem: For every city, compare each restaurant's rating with the previous restaurant's rating.
-- Requirements:
-- 1. Display RestaurantName, City, and Rating.
-- 2. Use LAG() to get the previous restaurant's rating.
-- 3. Calculate Rating_Difference = Current Rating − Previous Rating.
-- 4. Exclude NULL ratings.
-- 5. Sort restaurants city-wise by rating, highest first.

WITH Ratings AS (
    SELECT
        RestaurantName,
        City,
        Rating,
        LAG(Rating) OVER (
            PARTITION BY City
            ORDER BY Rating DESC
        ) AS Previous_Restaurant_Rating
    FROM zomato_dataset
    WHERE Rating IS NOT NULL
)
SELECT
    RestaurantName,
    City,
    Rating,
    Previous_Restaurant_Rating,
    ROUND(Rating - Previous_Restaurant_Rating, 1) AS Rating_Diff
FROM Ratings
ORDER BY City, Rating DESC;


-- 4. DENSE_RANK() — Ranking by Votes

-- Q5 — Window Functions: Running Rank by Votes
-- Business question: Find the top 3 most popular restaurants in each city based on their number of votes.
-- Requirements:
-- 1. Display RestaurantName, City, Votes, and City_Rank.
-- 2. Use DENSE_RANK().
-- 3. Rank restaurants separately within each city.
-- 4. Highest votes should receive rank 1.
-- 5. Exclude NULL votes.
-- 6. Show only the top 3 ranks per city.


WITH Ranked AS (
    SELECT
        RestaurantName,
        City,
        Votes,
        DENSE_RANK() OVER (
            PARTITION BY City
            ORDER BY Votes DESC
        ) AS City_Rank
    FROM zomato_dataset
    WHERE Votes IS NOT NULL
)
SELECT
    RestaurantName,
    City,
    Votes,
    City_Rank
FROM Ranked
WHERE City_Rank <= 3
ORDER BY City, City_Rank, Votes DESC;


-- 5. Running Total

-- Q6 — Running Total
-- Find the cumulative total of restaurant votes within each city.

SELECT
    City,
    RestaurantName,
    Votes,
    SUM(Votes) OVER (
        PARTITION BY City
        ORDER BY Votes ASC
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS Running_Total_Votes
FROM zomato_dataset
WHERE Votes IS NOT NULL;


-- 6. Moving Average

-- Q7 — Moving Average
-- Find the 3-row moving average of restaurant ratings within each city.

SELECT
    RestaurantName,
    City,
    Rating,
    AVG(Rating) OVER (
        PARTITION BY City
        ORDER BY Rating ASC
        ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
    ) AS Moving_Avg_Rating
FROM zomato_dataset
WHERE Rating IS NOT NULL;


-- 7. Window Functions with CASE

-- Q8 — Final Window Function Question
-- Find each restaurant's rating difference from its city's average rating.
-- Requirements:
-- 1. Use AVG() as a window function.
-- 2. Partition by City.
-- 3. Calculate Rating - City_Avg_Rating.
-- 4. Use CASE to categorise:
--    - Difference above 0.5 → Above Average
--    - Difference from 0 to 0.5 → Slightly Above
--    - Difference from -0.5 to below 0 → Slightly Below
--    - Below -0.5 → Below Average
-- 5. Exclude NULL ratings.

SELECT
    RestaurantName,
    City,
    Rating,
    ROUND(
        AVG(Rating) OVER (PARTITION BY City),
        2
    ) AS City_Avg_Rating,
    ROUND(
        Rating - AVG(Rating) OVER (PARTITION BY City),
        2
    ) AS Rating_Difference,
    CASE
        WHEN Rating - AVG(Rating) OVER (PARTITION BY City) > 0.5
            THEN 'Above Average'
        WHEN Rating - AVG(Rating) OVER (PARTITION BY City) >= 0
            THEN 'Slightly Above'
        WHEN Rating - AVG(Rating) OVER (PARTITION BY City) >= -0.5
            THEN 'Slightly Below'
        ELSE 'Below Average'
    END AS Performance_Category
FROM zomato_dataset
WHERE Rating IS NOT NULL;
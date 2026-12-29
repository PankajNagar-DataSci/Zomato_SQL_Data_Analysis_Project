-- SCRIPT: 05_Advanced_SQL_Subqueries.sql
-- PURPOSE: Practise SQL subqueries to solve business problems using filtering, aggregation and comparison logic


-- Q1/6 — Above-Overall-Average Restaurants
-- Find all restaurants whose rating is higher than the overall average rating in the Zomato dataset.

SELECT
    RestaurantName,
    City,
    Rating
FROM zomato_dataset
WHERE Rating > (
    SELECT AVG(Rating)
    FROM zomato_dataset
);


-- Q2/6 — Above-City-Average Restaurants
-- Business question: Find restaurants whose rating is higher than the average rating of their own city.

SELECT
    z1.RestaurantName,
    z1.City,
    z1.Rating
FROM zomato_dataset AS z1
WHERE z1.Rating > (
    SELECT AVG(z2.Rating)
    FROM zomato_dataset AS z2
    WHERE z2.City = z1.City
)
ORDER BY z1.Rating DESC;

-- Alternative approach using a CTE and JOIN

WITH City_Average AS (
    SELECT
        City,
        AVG(Rating) AS Avg_Rating
    FROM zomato_dataset
    GROUP BY City
)
SELECT
    z.RestaurantName,
    z.City,
    z.Rating
FROM zomato_dataset AS z
INNER JOIN City_Average AS ca
    ON z.City = ca.City
WHERE z.Rating > ca.Avg_Rating;


-- Subqueries — Q3/6: Restaurants with Above-Average Votes
-- Business question: Find all restaurants whose votes are higher than the overall average number of votes across the dataset.

SELECT
    RestaurantName,
    City,
    Votes
FROM zomato_dataset
WHERE Votes > (
    SELECT AVG(Votes)
    FROM zomato_dataset
);


-- Q4/6 — Restaurants with Maximum Rating in Each City
-- Business question: Find the restaurant(s) with the highest rating in each city.

-- Approach 1: Correlated Subquery

SELECT
    z.RestaurantName,
    z.City,
    z.Rating
FROM zomato_dataset AS z
WHERE z.Rating = (
    SELECT MAX(c.Rating)
    FROM zomato_dataset AS c
    WHERE c.City = z.City
);

-- Approach 2: CTE + JOIN

WITH City_Wise_Rating AS (
    SELECT
        City,
        MAX(Rating) AS Rating
    FROM zomato_dataset
    GROUP BY City
)
SELECT
    z.RestaurantName,
    z.City,
    z.Rating
FROM zomato_dataset AS z
INNER JOIN City_Wise_Rating AS c
    ON z.City = c.City
WHERE z.Rating = c.Rating;



-- Subqueries — Q5/6: IN Operator
-- Business question: Find all restaurants located in cities that have more than 500 restaurants in the dataset.

-- Approach 1: IN Operator

SELECT
    RestaurantName,
    City,
    Rating
FROM zomato_dataset
WHERE City IN (
    SELECT City
    FROM zomato_dataset
    GROUP BY City
    HAVING COUNT(RestaurantName) > 500
);

-- Approach 2: CTE + JOIN

WITH Big_Cities AS (
    SELECT City
    FROM zomato_dataset
    WHERE City IS NOT NULL
    GROUP BY City
    HAVING COUNT(*) > 500
)
SELECT
    z.RestaurantName,
    z.City,
    z.Rating
FROM zomato_dataset AS z
INNER JOIN Big_Cities AS b
    ON z.City = b.City;

-- Approach 3: Subquery in FROM + JOIN

SELECT
    z.RestaurantName,
    z.City,
    z.Rating
FROM zomato_dataset AS z
INNER JOIN (
    SELECT City
    FROM zomato_dataset
    GROUP BY City
    HAVING COUNT(*) > 500
) AS c
    ON z.City = c.City;


-- Q6 — Subqueries
-- Find restaurants whose rating is equal to the highest rating in their respective country.
-- Display:
-- - RestaurantName
-- - City
-- - CountryCode
-- - Rating
-- Concepts: Subquery + JOIN/aggregation logic.

SELECT
    z1.RestaurantName,
    z1.City,
    z1.CountryCode,
    z1.Rating
FROM zomato_dataset AS z1
INNER JOIN (
    SELECT
        CountryCode,
        MAX(Rating) AS Rating
    FROM zomato_dataset
    GROUP BY CountryCode
) AS z2
    ON z1.CountryCode = z2.CountryCode
WHERE z1.Rating = z2.Rating;

-- SCRIPT: 08_Advanced_SQL_Views_and_UNION.sql
-- PURPOSE: Create reusable SQL views and combine datasets using UNION and UNION ALL

-- 1. Creating and Managing Views
-- Q1 — Create a view of high-rated restaurants.

CREATE VIEW High_Rated_Restaurants AS
SELECT
    RestaurantName,
    City,
    Rating,
    Votes
FROM zomato_dataset
WHERE Rating >= 4.5;

-- Retrieve records from the view.
SELECT *
FROM High_Rated_Restaurants
ORDER BY Rating DESC;

-- Display all views in the current database.
SHOW FULL TABLES
WHERE Table_type = 'VIEW';

-- Modify the existing view using CREATE OR REPLACE VIEW.
CREATE OR REPLACE VIEW High_Rated_Restaurants AS
SELECT
    RestaurantName,
    City,
    Rating,
    Votes
FROM zomato_dataset
WHERE Rating >= 4.0;

-- Delete the view.
DROP VIEW High_Rated_Restaurants;


-- 2. Advanced Views — City-wise Performance

-- Q4 — Advanced View: City-wise Restaurant Performance
-- Business requirement: Your manager wants a reusable city-level performance report.
-- Create a View named City_Performance_Report containing:
-- - City
-- - Total_Restaurants
-- - Avg_Rating
-- - Total_Votes
-- - Online_Delivery_Restaurants
-- - Delivery_Percentage
-- Requirements:
-- 1. Use aggregate functions.
-- 2. Use GROUP BY City.
-- 3. Use conditional aggregation with CASE.
-- 4. Round average rating and delivery percentage to 2 decimal places.
-- 5. Exclude cities with fewer than 10 restaurants using HAVING.
-- You should combine CREATE VIEW with concepts you've already learned: GROUP BY, CASE, HAVING and aggregate functions.

CREATE VIEW City_Performance_Report AS
SELECT
    City,
    COUNT(RestaurantID) AS Total_Restaurants,
    ROUND(AVG(Rating), 2) AS Avg_Rating,
    SUM(Votes) AS Total_Votes,
    SUM(
        CASE
            WHEN Has_Online_delivery = 'Yes' THEN 1
            ELSE 0
        END
    ) AS Online_Delivery_Restaurants,
    ROUND(
        SUM(
            CASE
                WHEN Has_Online_delivery = 'Yes' THEN 1
                ELSE 0
            END
        ) * 100.0 / COUNT(RestaurantID),
        2
    ) AS Delivery_Percentage
FROM zomato_dataset
GROUP BY City
HAVING COUNT(RestaurantID) >= 10;

-- Retrieve the city performance report.
SELECT *
FROM City_Performance_Report
ORDER BY City;

-- Delete the view.
DROP VIEW City_Performance_Report;


-- 3. Advanced Views — Restaurant Performance

-- Q5 — Advanced View: Restaurant Performance Report
-- Business requirement: Management wants to identify which restaurants are performing above or below their city's average rating.
-- Create a View named Restaurant_Performance_Report.
-- Required columns
-- 1. RestaurantName
-- 2. City
-- 3. Rating
-- 4. City_Avg_Rating
-- 5. Rating_Difference
-- 6. Performance_Category
-- Requirements
-- - Use AVG() as a Window Function.
-- - Use PARTITION BY City.
-- - Calculate Rating - City_Avg_Rating.
-- - Use CASE for classification:
-- Rating Difference    Category
-- Above 0.5            Above Average
-- 0 to 0.5             Slightly Above
-- -0.5 to below 0      Slightly Below
-- Below -0.5           Below Average
-- - Exclude NULL ratings.
-- - Round average rating and rating difference to 2 decimal places.

CREATE VIEW Restaurant_Performance_Report AS
SELECT
    RestaurantName,
    City,
    Rating,
    City_Avg_Rating,
    Rating_Difference,
    CASE
        WHEN Rating_Difference > 0.5
            THEN 'Above Average'
        WHEN Rating_Difference >= 0
            THEN 'Slightly Above'
        WHEN Rating_Difference >= -0.5
            THEN 'Slightly Below'
        ELSE 'Below Average'
    END AS Performance_Category
FROM (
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
        ) AS Rating_Difference
    FROM zomato_dataset
    WHERE Rating IS NOT NULL
) AS Restaurant_Ratings;

-- Retrieve the restaurant performance report.
SELECT *
FROM Restaurant_Performance_Report
ORDER BY City;

-- Delete the view.
DROP VIEW Restaurant_Performance_Report; -- If needed


-- 4. UNION — Combining Results from Multiple Queries

-- Q2 — UNION with different conditions
-- Business requirement: Create a combined list of restaurants that meet either of these conditions:
-- - Restaurants with Rating >= 4.5 (Excellent-rated).
-- - Restaurants with Votes >= 1000 (Highly popular).
-- Requirements:
-- 1. Display RestaurantName, City, Rating, Votes.
-- 2. Use two separate SELECT queries.
-- 3. Combine them using UNION.
-- 4. Sort the final result by Rating DESC.
-- Important: A restaurant satisfying both conditions should appear only once because we're using UNION.

-- Approach 1: Basic UNION

SELECT
    RestaurantName,
    City,
    Rating,
    Votes
FROM zomato_dataset
WHERE Rating >= 4.5

UNION

SELECT
    RestaurantName,
    City,
    Rating,
    Votes
FROM zomato_dataset
WHERE Votes >= 1000

ORDER BY Rating DESC;


-- Approach 2: UNION with category labels

SELECT
    RestaurantName,
    City,
    Rating,
    Votes,
    CASE
        WHEN Rating >= 4.5 THEN 'Excellent-rated'
        ELSE 'Not Excellent-rated'
    END AS Rated,
    CASE
        WHEN Votes >= 1000 THEN 'Highly Popular'
        ELSE 'Not Highly Popular'
    END AS Popularity
FROM (
    SELECT
        RestaurantName,
        City,
        Rating,
        Votes
    FROM zomato_dataset
    WHERE Rating >= 4.5

    UNION

    SELECT
        RestaurantName,
        City,
        Rating,
        Votes
    FROM zomato_dataset
    WHERE Votes >= 1000
) AS Combined
ORDER BY Rating DESC;


-- 5. UNION ALL — Combining Results Without Removing Duplicates

-- UNION – Question 3
-- Business Scenario: Management wants to identify restaurants that fall into either of these categories:
-- 1. Restaurants with Price_range = 4 (Premium).
-- 2. Restaurants with Rating >= 4.5.
-- Requirements:
-- - Use UNION ALL.
-- - Display RestaurantName, City, Price_range, Rating.
-- - Sort the final result by City.

SELECT
    RestaurantName,
    City,
    Price_range,
    Rating
FROM zomato_dataset
WHERE Rating >= 4.5

UNION ALL

SELECT
    RestaurantName,
    City,
    Price_range,
    Rating
FROM zomato_dataset
WHERE Price_range = 4

ORDER BY City;


-- 6. UNION — Business Analysis

-- Question 4 – Business Analysis
-- Scenario: Zomato wants to identify restaurants that offer at least one of these services:
-- - Online delivery.
-- - Table booking.
-- Your task:
-- 1. Use UNION to combine the results.
-- 2. Display RestaurantName, City, Has_Online_delivery, Has_Table_booking.
-- 3. Remove duplicate restaurants.
-- 4. Sort by City.

SELECT
    RestaurantName,
    City,
    Has_Online_delivery,
    Has_Table_booking
FROM zomato_dataset
WHERE Has_Online_delivery = 'Yes'

UNION

SELECT
    RestaurantName,
    City,
    Has_Online_delivery,
    Has_Table_booking
FROM zomato_dataset
WHERE Has_Table_booking = 'Yes'

ORDER BY City;

	
-- SCRIPT: 06_Advanced_SQL_CTEs.sql
-- PURPOSE: Practise Common Table Expressions (CTEs) to organise complex queries and solve business problems

-- CTE — Q1
-- Find the top 5 cities with the highest average restaurant ratings, considering only cities with at least 10 rated restaurants.
-- Approach 1: Normal Query (without using CTE)

SELECT
    City,
    ROUND(AVG(Rating), 2) AS Avg_Rating,
    COUNT(Rating) AS Total_Restaurants
FROM zomato_dataset
GROUP BY City
HAVING COUNT(Rating) >= 10
ORDER BY Avg_Rating DESC
LIMIT 5;

-- Approach 2: Using CTE

WITH City_Ratings AS (
    SELECT
        City,
        AVG(Rating) AS Avg_Rating,
        COUNT(Rating) AS Total_Restaurants
    FROM zomato_dataset
    GROUP BY City
)
SELECT
    City,
    ROUND(Avg_Rating, 2) AS Avg_Rating,
    Total_Restaurants
FROM City_Ratings
WHERE Total_Restaurants >= 10
ORDER BY Avg_Rating DESC
LIMIT 5;


-- CTE — Q2
-- Find the top 10 cities with the highest number of restaurants offering online delivery.
-- Approach 1: Normal Query (without using CTE)

SELECT
    City,
    COUNT(RestaurantID) AS Total_Restaurants,
    SUM(
        CASE
            WHEN Has_Online_delivery = 'Yes' THEN 1
            ELSE 0
        END
    ) AS Online_Delivery_Restaurants
FROM zomato_dataset
GROUP BY City
ORDER BY Online_Delivery_Restaurants DESC
LIMIT 10;

-- Approach 2: Using CTE

WITH Dataset AS (
    SELECT
        City,
        COUNT(RestaurantID) AS Total_Restaurants,
        SUM(
            CASE
                WHEN Has_Online_delivery = 'Yes' THEN 1
                ELSE 0
            END
        ) AS Online_Delivery_Restaurants
    FROM zomato_dataset
    GROUP BY City
)
SELECT
    City,
    Total_Restaurants,
    Online_Delivery_Restaurants
FROM Dataset
WHERE Total_Restaurants >= 10
ORDER BY Online_Delivery_Restaurants DESC
LIMIT 10;


-- CTE — Q3: Multiple CTEs
-- Business problem: Identify cities where restaurants have both:
-- Average rating above the overall dataset average.
-- Online delivery availability above 30%.

-- Intermediate Query: Compare City Average Rating with Overall Average Rating

WITH Overall_Avg AS (
    SELECT AVG(Rating) AS Overall_Avg_Rating
    FROM zomato_dataset
)
SELECT
    z.City,
    ROUND(AVG(z.Rating), 2) AS Avg_Rating
FROM zomato_dataset AS z
CROSS JOIN Overall_Avg AS oa
GROUP BY z.City, oa.Overall_Avg_Rating
HAVING AVG(z.Rating) > oa.Overall_Avg_Rating
ORDER BY Avg_Rating DESC;

-- Final Approach: Multiple CTEs with Rating and Online Delivery Conditions

WITH City_Ratings AS (
    SELECT
        City,
        AVG(Rating) AS Avg_Rating,
        COUNT(RestaurantID) AS Total_Restaurants
    FROM zomato_dataset
    GROUP BY City
),
City_Delivery AS (
    SELECT
        City,
        SUM(
            CASE
                WHEN Has_Online_delivery = 'Yes' THEN 1
                ELSE 0
            END
        ) AS Online_Delivery_Restaurants
    FROM zomato_dataset
    GROUP BY City
),
Overall_Avg AS (
    SELECT AVG(Rating) AS Overall_Avg_Rating
    FROM zomato_dataset
)
SELECT
    cr.City,
    ROUND(cr.Avg_Rating, 2) AS Avg_Rating,
    cr.Total_Restaurants,
    cd.Online_Delivery_Restaurants,
    ROUND(
        cd.Online_Delivery_Restaurants * 100.0 / cr.Total_Restaurants,
        2
    ) AS Delivery_Percentage
FROM City_Ratings AS cr
INNER JOIN City_Delivery AS cd
    ON cr.City = cd.City
CROSS JOIN Overall_Avg AS oa
WHERE cr.Total_Restaurants >= 10
    AND cd.Online_Delivery_Restaurants * 100.0 / cr.Total_Restaurants > 30
    AND cr.Avg_Rating > oa.Overall_Avg_Rating
ORDER BY cr.Avg_Rating DESC
LIMIT 10;


-- CTE — Q4: City Performance vs Country Performance
-- Business problem: Find cities whose average restaurant rating is higher than their respective country's average rating.
-- Display:
-- - Country Name
-- - City
-- - City Average Rating
-- - Country Average Rating
-- Requirements:
-- 1. Use a CTE to calculate country-wise average ratings.
-- 2. Use a JOIN with country_mapping.
-- 3. Compare each city's average rating with its country's average rating.
-- 4. Include only cities with at least 10 rated restaurants.
-- 5. Sort by City Average Rating (highest first).
-- 6. Show the top 10 results.
-- Concepts: CTE + JOIN + GROUP BY + HAVING.

WITH
country_avg AS (
    SELECT
        z.CountryCode,
        c.CountryName,
        AVG(z.Rating) AS Country_Avg_Rating
    FROM zomato_dataset AS z
    INNER JOIN country_mapping AS c
        ON z.CountryCode = c.CountryCode
    GROUP BY z.CountryCode, c.CountryName
),
city_avg AS (
    SELECT
        CountryCode,
        City,
        AVG(Rating) AS City_Avg_Rating,
        COUNT(Rating) AS Total_Rated_Restaurants
    FROM zomato_dataset
    GROUP BY CountryCode, City
)
SELECT
    ca.CountryName,
    ci.City,
    ROUND(ci.City_Avg_Rating, 2) AS City_Avg_Rating,
    ROUND(ca.Country_Avg_Rating, 2) AS Country_Avg_Rating
FROM city_avg AS ci
INNER JOIN country_avg AS ca
    ON ci.CountryCode = ca.CountryCode
WHERE ci.City_Avg_Rating > ca.Country_Avg_Rating
    AND ci.Total_Rated_Restaurants >= 10
ORDER BY ci.City_Avg_Rating DESC
LIMIT 10;


-- CTE — Q5: Restaurant Performance Categories
-- Business problem: Categorise restaurants based on their rating compared with the average rating of their city.
-- Requirements:
-- 1. First CTE: Calculate the average rating of each city.
-- 2. Second CTE: Join restaurant data with city averages and calculate each restaurant's rating difference from its city average.
-- 3. In the final query, classify restaurants using CASE:
-- Rating difference    Category
-- Greater than +0.5    Above Average
-- 0 to +0.5            Slightly Above
-- 0 to -0.5            Slightly Below
-- Less than -0.5       Below Average
-- Display:
-- - RestaurantName
-- - City
-- - Rating
-- - City Average Rating
-- - Rating Difference
-- - Performance Category
-- Additional conditions:
-- - Exclude restaurants with NULL ratings.
-- - Show only the top 20 restaurants with the highest rating difference.
-- Concepts: Multiple CTEs + JOIN + CASE + calculated columns.

WITH City_Avg AS (
    SELECT
        City,
        AVG(Rating) AS Avg_Rating
    FROM zomato_dataset
    GROUP BY City
),
Restaurant_Performance AS (
    SELECT
        z.RestaurantName,
        z.City,
        z.Rating,
        ca.Avg_Rating,
        z.Rating - ca.Avg_Rating AS Rating_Difference
    FROM zomato_dataset AS z
    INNER JOIN City_Avg AS ca
        ON z.City = ca.City
    WHERE z.Rating IS NOT NULL
)
SELECT
    RestaurantName,
    City,
    Rating,
    ROUND(Avg_Rating, 2) AS City_Avg_Rating,
    ROUND(Rating_Difference, 2) AS Rating_Difference,
    CASE
        WHEN Rating_Difference > 0.5 THEN 'Above Average'
        WHEN Rating_Difference >= 0 THEN 'Slightly Above'
        WHEN Rating_Difference >= -0.5 THEN 'Slightly Below'
        ELSE 'Below Average'
    END AS Performance_Category
FROM Restaurant_Performance
ORDER BY Rating_Difference DESC
LIMIT 20;




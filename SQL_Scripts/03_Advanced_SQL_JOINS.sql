-- SCRIPT: 03_Advanced_SQL_JOINS.sql
-- PURPOSE: Practise SQL JOIN operations to combine restaurant and country data and solve business requirements

-- Country Mapping Table Setup

SELECT DISTINCT CountryCode
FROM zomato_dataset
ORDER BY CountryCode;

CREATE TABLE IF NOT EXISTS country_mapping (
    CountryCode INT PRIMARY KEY,
    CountryName VARCHAR(100)
);

INSERT INTO country_mapping (CountryCode, CountryName)
VALUES
    (1, 'India'),
    (14, 'Australia'),
    (30, 'Brazil'),
    (37, 'Canada'),
    (94, 'Indonesia'),
    (148, 'New Zealand'),
    (162, 'Philippines'),
    (166, 'Qatar'),
    (184, 'Singapore'),
    (189, 'South Africa'),
    (191, 'Sri Lanka'),
    (208, 'Turkey'),
    (214, 'UAE'),
    (215, 'United Kingdom'),
    (216, 'United States')
ON DUPLICATE KEY UPDATE
    CountryName = VALUES(CountryName); -- I used ON DUPLICATE KEY UPDATE in the mapping table so rerunning the script won't produce a duplicate primary-key error.

SELECT *
FROM country_mapping;


-- JOIN Question 1/8 – INNER JOIN
-- Business requirement: The management wants a report showing each restaurant's name, city, and country.

SELECT
    z.RestaurantName,
    z.City,
    c.CountryName
FROM zomato_dataset AS z
INNER JOIN country_mapping AS c
    ON z.CountryCode = c.CountryCode;


-- JOIN Question 2/8 – LEFT JOIN
-- Business requirement: Management wants to see all restaurants, including those that don't have a matching country record in the mapping table.

SELECT
    z.RestaurantName,
    z.City,
    c.CountryName
FROM zomato_dataset AS z
LEFT JOIN country_mapping AS c
    ON z.CountryCode = c.CountryCode;


-- JOIN Question 3/8 – RIGHT JOIN
-- Business requirement: Management wants to see every country in the mapping table, even if no restaurant exists for that country.

SELECT
    c.CountryName,
    COUNT(z.RestaurantID) AS Total_Restaurants
FROM zomato_dataset AS z
RIGHT JOIN country_mapping AS c
    ON z.CountryCode = c.CountryCode
GROUP BY c.CountryCode, c.CountryName;


-- JOIN Q4 — Self JOIN
-- Business requirement: Find pairs of restaurants located in the same city, excluding a restaurant being paired with itself.

SELECT
    z1.RestaurantName AS Restaurant_1,
    z2.RestaurantName AS Restaurant_2,
    z1.City
FROM zomato_dataset AS z1
INNER JOIN zomato_dataset AS z2
    ON z1.City = z2.City
    AND z1.RestaurantID < z2.RestaurantID;


-- JOIN Q5 — Multiple-table JOIN
-- Business requirement: Generate a restaurant report showing:
-- 1. Restaurant Name
-- 2. City
-- 3. Country Name
-- 4. Currency
-- Note: The multiple-table JOIN concept was considered, but only two tables were available and sufficient to fulfil this requirement.

SELECT
    z.RestaurantName,
    z.City,
    c.CountryName,
    z.Currency
FROM zomato_dataset AS z
INNER JOIN country_mapping AS c
    ON z.CountryCode = c.CountryCode;


-- JOIN Q6 — JOIN + GROUP BY
-- Business requirement: Find the total number of restaurants in each country.

SELECT
    c.CountryName AS Country_Name,
    COUNT(z.RestaurantID) AS Total_Restaurant
FROM zomato_dataset AS z
INNER JOIN country_mapping AS c
    ON z.CountryCode = c.CountryCode
GROUP BY c.CountryCode, c.CountryName
ORDER BY Total_Restaurant DESC;


-- JOIN Q7 — JOIN + HAVING
-- Business requirement: Find countries having more than 100 restaurants.

SELECT
    c.CountryName AS Country_Name,
    COUNT(z.RestaurantID) AS Total_Restaurant
FROM zomato_dataset AS z
INNER JOIN country_mapping AS c
    ON z.CountryCode = c.CountryCode
GROUP BY c.CountryCode, c.CountryName
HAVING COUNT(z.RestaurantID) >= 100
ORDER BY Total_Restaurant DESC;


-- JOIN Q8 — Real-world Business Analysis
-- Business requirement: Find the top 5 countries with the highest average restaurant ratings.

SELECT
    c.CountryName AS Country_Name,
    ROUND(AVG(z.Rating), 2) AS Avg_Rating,
    COUNT(z.Rating) AS Total_Rated_Restaurants
FROM zomato_dataset AS z
INNER JOIN country_mapping AS c
    ON z.CountryCode = c.CountryCode
WHERE z.Rating IS NOT NULL
GROUP BY c.CountryCode, c.CountryName
HAVING COUNT(z.Rating) >= 10
ORDER BY Avg_Rating DESC
LIMIT 5;


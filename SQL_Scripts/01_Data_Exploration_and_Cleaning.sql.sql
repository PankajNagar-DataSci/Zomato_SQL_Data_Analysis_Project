
-- SCRIPT: 01_Data_Exploration_and_Cleaning.sql
-- PURPOSE: Explore, inspect and clean the Zomato dataset


-- 1. Database Setup and Initial Exploration

CREATE DATABASE IF NOT EXISTS zomato_analysis;
USE zomato_analysis;

SET SQL_SAFE_UPDATES = 0;

SELECT COUNT(*) AS Total_Restaurants
FROM zomato_dataset;

SELECT COUNT(*) AS Total_Columns
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'zomato_analysis'
  AND TABLE_NAME = 'zomato_dataset';

DESCRIBE zomato_dataset;

SELECT *
FROM zomato_dataset
LIMIT 10;


-- 2. Data Quality Checks

SELECT
    RestaurantID,
    COUNT(*) AS Duplicate_Count
FROM zomato_dataset
GROUP BY RestaurantID
HAVING COUNT(*) > 1;

SELECT
    COUNT(*) AS Total_Rows,
    SUM(Address IS NULL) AS Missing_Address,
    SUM(Average_Cost_for_two IS NULL) AS Missing_Cost,
    SUM(City IS NULL) AS Missing_City,
    SUM(Cuisines IS NULL) AS Missing_Cuisines,
    SUM(Rating IS NULL) AS Missing_Rating,
    SUM(Votes IS NULL) AS Missing_Votes
FROM zomato_dataset;

SELECT
    SUM(TRIM(Address) = '') AS Blank_Address,
    SUM(TRIM(City) = '') AS Blank_City,
    SUM(TRIM(Cuisines) = '') AS Blank_Cuisines,
    SUM(TRIM(Currency) = '') AS Blank_Currency,
    SUM(TRIM(Has_Online_delivery) = '') AS Blank_Online_Delivery,
    SUM(TRIM(Has_Table_booking) = '') AS Blank_Table_Booking,
    SUM(TRIM(Is_delivering_now) = '') AS Blank_Delivering_Now,
    SUM(TRIM(Locality) = '') AS Blank_Locality,
    SUM(TRIM(LocalityVerbose) = '') AS Blank_LocalityVerbose,
    SUM(TRIM(RestaurantName) = '') AS Blank_RestaurantName,
    SUM(TRIM(Switch_to_order_menu) = '') AS Blank_Switch_Menu
FROM zomato_dataset;


-- 3. Cleaning Missing and Inconsistent Values

SELECT
    RestaurantID,
    RestaurantName,
    City,
    Cuisines
FROM zomato_dataset
WHERE TRIM(Cuisines) = '';

UPDATE zomato_dataset
SET Cuisines = 'Unknown'
WHERE TRIM(Cuisines) = '';

SELECT DISTINCT Has_Online_delivery
FROM zomato_dataset;

SELECT DISTINCT Has_Table_booking
FROM zomato_dataset;

SELECT DISTINCT Is_delivering_now
FROM zomato_dataset;

SELECT DISTINCT Switch_to_order_menu
FROM zomato_dataset;

SELECT DISTINCT Currency
FROM zomato_dataset;

SELECT
    Currency,
    COUNT(*) AS Restaurant_Count
FROM zomato_dataset
GROUP BY Currency
ORDER BY Restaurant_Count DESC;

SELECT
    CountryCode,
    City,
    COUNT(*) AS Restaurant_Count
FROM zomato_dataset
WHERE Currency = 'Pounds(?)'
GROUP BY CountryCode, City
ORDER BY Restaurant_Count DESC;

UPDATE zomato_dataset
SET Currency = 'Pounds(£)'
WHERE Currency = 'Pounds(?)';

SELECT
    CountryCode,
    COUNT(*) AS Restaurant_Count
FROM zomato_dataset
GROUP BY CountryCode
ORDER BY CountryCode;

SELECT
    COUNT(*) AS Total_Rows,
    SUM(CountryCode IS NULL) AS Missing_CountryCode,
    COUNT(DISTINCT CountryCode) AS Unique_CountryCodes
FROM zomato_dataset;


-- 4. City and Restaurant Name Investigation

SELECT
    City,
    COUNT(*) AS Restaurant_Count
FROM zomato_dataset
GROUP BY City
ORDER BY Restaurant_Count DESC;

SELECT DISTINCT City
FROM zomato_dataset
WHERE City LIKE '%?%';

UPDATE zomato_dataset
SET City = 'Brasília'
WHERE City = 'Bras?lia';

UPDATE zomato_dataset
SET City = 'São Paulo'
WHERE City = 'S?o Paulo';

UPDATE zomato_dataset
SET City = 'İstanbul'
WHERE City = '?stanbul';

SELECT DISTINCT City
FROM zomato_dataset
WHERE City LIKE '%?%';

SELECT
    RestaurantName,
    City,
    COUNT(*) AS Duplicate_Count
FROM zomato_dataset
GROUP BY RestaurantName, City
HAVING COUNT(*) > 1
ORDER BY Duplicate_Count DESC;

SELECT
    RestaurantName,
    COUNT(*) AS Record_Count
FROM zomato_dataset
WHERE RestaurantName LIKE '%?%'
GROUP BY RestaurantName
ORDER BY RestaurantName;

SELECT
    COUNT(*) AS Affected_Rows,
    COUNT(DISTINCT RestaurantName) AS Affected_Unique_Names
FROM zomato_dataset
WHERE RestaurantName LIKE '%?%';


-- 5. Numerical Data Validation

SELECT
    MIN(Average_Cost_for_two) AS Min_Cost,
    MAX(Average_Cost_for_two) AS Max_Cost,
    MIN(Price_range) AS Min_Price_Range,
    MAX(Price_range) AS Max_Price_Range,
    MIN(Rating) AS Min_Rating,
    MAX(Rating) AS Max_Rating,
    MIN(Votes) AS Min_Votes,
    MAX(Votes) AS Max_Votes
FROM zomato_dataset;

SELECT
    RestaurantName,
    City,
    CountryCode,
    Currency,
    Average_Cost_for_two
FROM zomato_dataset
WHERE Average_Cost_for_two >= 100000
ORDER BY Average_Cost_for_two DESC;

SELECT
    RestaurantName,
    City,
    Average_Cost_for_two,
    Rating,
    Votes
FROM zomato_dataset
WHERE Average_Cost_for_two = 0
ORDER BY City;

UPDATE zomato_dataset
SET Average_Cost_for_two = NULL
WHERE Average_Cost_for_two = 0;

SELECT
    Price_range,
    COUNT(*) AS Restaurant_Count
FROM zomato_dataset
GROUP BY Price_range
ORDER BY Price_range;


-- 6. Rating and Vote Validation

SELECT
    Rating,
    COUNT(*) AS Restaurant_Count
FROM zomato_dataset
GROUP BY Rating
ORDER BY Rating;

SELECT
    COUNT(*) AS Total_Restaurants,
    SUM(Votes = 0) AS Zero_Votes,
    SUM(Votes > 0) AS Restaurants_With_Votes,
    AVG(Votes) AS Average_Votes
FROM zomato_dataset
WHERE Rating = 1;

SELECT
    Rating,
    COUNT(*) AS Restaurant_Count
FROM zomato_dataset
WHERE Votes = 0
GROUP BY Rating
ORDER BY Rating;

SELECT
    RestaurantName,
    City,
    Rating,
    Votes
FROM zomato_dataset
WHERE Rating = 1
  AND Votes = 0
LIMIT 10;

UPDATE zomato_dataset
SET Rating = NULL
WHERE Rating = 1
  AND Votes = 0;

SELECT COUNT(*) AS Missing_Ratings
FROM zomato_dataset
WHERE Rating IS NULL;

SELECT COUNT(*) AS Zero_Vote_Restaurants
FROM zomato_dataset
WHERE Votes = 0;

SELECT
    RestaurantName,
    City,
    Votes
FROM zomato_dataset
ORDER BY Votes DESC
LIMIT 10;

SELECT
    MIN(Votes) AS Minimum_Votes,
    MAX(Votes) AS Maximum_Votes,
    AVG(Votes) AS Average_Votes,
    ROUND(AVG(Votes), 0) AS Rounded_Average,
    COUNT(*) AS Total_Restaurants
FROM zomato_dataset;


-- 7. Final Data Quality Validation

SELECT
    COUNT(*) AS Total_Rows,
    SUM(Average_Cost_for_two IS NULL) AS Missing_Cost,
    SUM(Rating IS NULL) AS Missing_Rating,
    SUM(Votes IS NULL) AS Missing_Votes,
    SUM(CountryCode IS NULL) AS Missing_CountryCode
FROM zomato_dataset;

SELECT
    RestaurantID,
    COUNT(*) AS Duplicate_Count
FROM zomato_dataset
GROUP BY RestaurantID
HAVING COUNT(*) > 1;


-- 8. Restore SQL Safe Updates

SET SQL_SAFE_UPDATES = 1;

-- SCRIPT: 04_Advanced_SQL_CASE_Statements.sql
-- PURPOSE: Use CASE statements for conditional logic, categorisation and business analysis

-- CASE Q1 — Basic CASE WHEN
-- Business requirement: Categorise restaurants based on their Price_range.
-- Price_range    Price_Category
-- 1              Budget
-- 2              Moderate
-- 3              Expensive
-- 4              Premium

SELECT *
FROM zomato_dataset;

SELECT
    RestaurantName,
    City,
    Price_range,
    CASE
        WHEN Price_range = 1 THEN 'Budget'
        WHEN Price_range = 2 THEN 'Moderate'
        WHEN Price_range = 3 THEN 'Expensive'
        WHEN Price_range = 4 THEN 'Premium'
        ELSE 'No Range'
    END AS Price_Category
FROM zomato_dataset;


-- CASE Q2 — Multiple Conditions
-- Business requirement: Categorise restaurants based on both Rating and Votes.
-- Condition                              Category
-- Rating >= 4.5 AND Votes >= 500         Excellent
-- Rating >= 4.0 AND Votes >= 200         Good
-- Rating >= 3.0                           Average
-- Otherwise                              Poor

SELECT
    RestaurantName,
    City,
    Rating,
    Votes,
    CASE
        WHEN Rating >= 4.5 AND Votes >= 500 THEN 'Excellent'
        WHEN Rating >= 4.0 AND Votes >= 200 THEN 'Good'
        WHEN Rating >= 3.0 THEN 'Average'
        ELSE 'Poor'
    END AS Performance_Category
FROM zomato_dataset;


-- CASE Q3 — Restaurant Engagement Categorisation
-- Classify restaurants based on customer engagement (Votes).
-- Votes          Category
-- 1,000 or more  Highly Popular
-- 500–999        Popular
-- 100–499        Average Engagement
-- Below 100      Low Engagement

SELECT
    RestaurantName,
    City,
    Votes,
    CASE
        WHEN Votes >= 1000 THEN 'Highly Popular'
        WHEN Votes >= 500 THEN 'Popular'
        WHEN Votes >= 100 THEN 'Average Engagement'
        WHEN Votes < 100 THEN 'Low Engagement'
        ELSE 'No Votes'
    END AS Restaurant_Engagement
FROM zomato_dataset;


-- CASE Q4 — Conditional Aggregation
-- Business question: Count how many restaurants fall into each performance category:
-- - Excellent: Rating >= 4.5
-- - Good: Rating >= 4.0 and below 4.5
-- - Average: Rating >= 3.0 and below 4.0
-- - Poor: Rating below 3.0
-- Task: Display four columns: Excellent, Good, Average, Poor, each showing the number of restaurants in that category.

SELECT
    SUM(CASE WHEN Rating >= 4.5 THEN 1 ELSE 0 END) AS Excellent,
    SUM(CASE WHEN Rating >= 4.0 AND Rating < 4.5 THEN 1 ELSE 0 END) AS Good,
    SUM(CASE WHEN Rating >= 3.0 AND Rating < 4.0 THEN 1 ELSE 0 END) AS Average,
    SUM(CASE WHEN Rating < 3.0 THEN 1 ELSE 0 END) AS Poor
FROM zomato_dataset;

SELECT
    CASE
        WHEN Rating >= 4.5 THEN 'Excellent'
        WHEN Rating >= 4.0 THEN 'Good'
        WHEN Rating >= 3.0 THEN 'Average'
        WHEN Rating < 3.0 THEN 'Poor'
        ELSE 'Not Rated'
    END AS Performance_Category,
    COUNT(RestaurantID) AS Total_Restaurants
FROM zomato_dataset
GROUP BY Performance_Category
ORDER BY Total_Restaurants DESC;


-- CASE Q5 — Conditional Business Analysis
-- Business question: Find the percentage of restaurants that offer online delivery in each city.

SELECT
    City,
    COUNT(RestaurantID) AS Total_Restaurants,
    SUM(CASE WHEN Has_Online_delivery = 'Yes' THEN 1 ELSE 0 END) AS Online_Delivery,
    ROUND(
        SUM(CASE WHEN Has_Online_delivery = 'Yes' THEN 1 ELSE 0 END)
        / COUNT(RestaurantID) * 100,
        2
    ) AS Delivery_Percentage
FROM zomato_dataset
GROUP BY City
ORDER BY Online_Delivery DESC;


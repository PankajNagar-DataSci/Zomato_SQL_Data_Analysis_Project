-- SCRIPT: 09_SQL_Problem_Solving.sql
-- PURPOSE: Apply SQL concepts to solve mixed business problems

-- Question 1/10 — City Rating Performance
-- Scenario: Zomato management wants to identify the top 5 cities with the highest average restaurant ratings.

SELECT
    City,
    ROUND(AVG(Rating), 2) AS Avg_Rating,
    COUNT(Rating) AS Total_Rated_Restaurants
FROM zomato_dataset
GROUP BY City
HAVING COUNT(Rating) >= 10
ORDER BY Avg_Rating DESC
LIMIT 5;


-- Question 2/10
-- Scenario: Zomato wants to identify countries where restaurants receive higher average ratings than the overall dataset average.

SELECT
    c.CountryName,
    ROUND(AVG(z.Rating), 2) AS Avg_Rating,
    COUNT(z.Rating) AS Total_Rated_Restaurants,
    ROUND(
        (SELECT AVG(Rating) FROM zomato_dataset),
        2
    ) AS Overall_Avg_Rating
FROM zomato_dataset AS z
INNER JOIN country_mapping AS c
    ON c.CountryCode = z.CountryCode
WHERE z.Rating IS NOT NULL
GROUP BY c.CountryCode, c.CountryName
HAVING COUNT(z.Rating) >= 10
   AND AVG(z.Rating) > (
       SELECT AVG(Rating)
       FROM zomato_dataset
   )
ORDER BY Avg_Rating DESC;


-- Q3. Top 5 most popular restaurants in each city
-- Question: Find the top 5 restaurants with the highest votes in each city. Include restaurant name, city, votes and rank. Exclude NULL votes.
WITH Ranked_Restaurants AS (
    SELECT
        RestaurantName,
        City,
        Votes,
        DENSE_RANK() OVER(
            PARTITION BY City
            ORDER BY Votes DESC
        ) AS City_Rank
    FROM zomato_dataset
    WHERE Votes IS NOT NULL
)
SELECT *
FROM Ranked_Restaurants
WHERE City_Rank <= 5
ORDER BY City, City_Rank;

-- Q4. Restaurant performance compared to city average
-- Question: Identify restaurants performing above their city's average rating. Display restaurant name, city, restaurant rating, city average rating and rating difference. Show the top 20.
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
    z.Rating,
    ROUND(c.Avg_Rating, 2) AS City_Avg_Rating,
    ROUND(z.Rating - c.Avg_Rating, 2) AS Rating_Difference
FROM zomato_dataset AS z
INNER JOIN City_Average AS c
    ON z.City = c.City
WHERE z.Rating IS NOT NULL
    AND z.Rating > c.Avg_Rating
ORDER BY Rating_Difference DESC
LIMIT 20;

-- Q5. Country-wise online delivery analysis
-- Question: Find the online delivery adoption percentage for each country. Display country name, total restaurants, restaurants offering online delivery and delivery percentage. Include countries with at least 10 restaurants.
SELECT
    c.CountryName,
    COUNT(z.RestaurantID) AS Total_Restaurants,
    SUM(
        CASE
            WHEN z.Has_Online_delivery = 'Yes' THEN 1
            ELSE 0
        END
    ) AS Online_Delivery_Restaurants,
    ROUND(
        SUM(
            CASE
                WHEN z.Has_Online_delivery = 'Yes' THEN 1
                ELSE 0
            END
        ) * 100.0 / COUNT(z.RestaurantID),
        2
    ) AS Delivery_Percentage
FROM zomato_dataset AS z
INNER JOIN country_mapping AS c
    ON z.CountryCode = c.CountryCode
GROUP BY c.CountryCode, c.CountryName
HAVING COUNT(z.RestaurantID) >= 10
ORDER BY Delivery_Percentage DESC;

-- Q6. Restaurants meeting multiple business conditions
-- Question: Find restaurants that have both online delivery and table booking, with a rating of at least 4.0 and at least 100 votes. Categorise them as 'Highly Rated' if rating is 4.5 or above, otherwise 'Good Rated'.
SELECT
    RestaurantName,
    City,
    Rating,
    Votes,
    Has_Online_delivery,
    Has_Table_booking,
    CASE
        WHEN Rating >= 4.5 THEN 'Highly Rated'
        ELSE 'Good Rated'
    END AS Rating_Category
FROM zomato_dataset
WHERE Has_Online_delivery = 'Yes'
    AND Has_Table_booking = 'Yes'
    AND Rating >= 4.0
    AND Votes >= 100
ORDER BY Rating DESC, Votes DESC;

-- Q7. City-wise restaurant ranking
-- Question: Rank cities based on their average restaurant rating. Include total rated restaurants and average rating. Only consider cities with at least 10 rated restaurants. Display the top 10 cities.
WITH City_Performance AS (
    SELECT
        City,
        COUNT(Rating) AS Total_Rated_Restaurants,
        ROUND(AVG(Rating), 2) AS Avg_Rating
    FROM zomato_dataset
    WHERE Rating IS NOT NULL
    GROUP BY City
    HAVING COUNT(Rating) >= 10
),
City_Ranking AS (
    SELECT
        City,
        Total_Rated_Restaurants,
        Avg_Rating,
        DENSE_RANK() OVER(
            ORDER BY Avg_Rating DESC
        ) AS City_Rank
    FROM City_Performance
)
SELECT *
FROM City_Ranking
WHERE City_Rank <= 10
ORDER BY City_Rank;

-- Q8. Create a reusable city performance View
-- Question: Create a View containing city, total restaurants, average rating, total votes and online delivery restaurants. Then retrieve the top 10 cities by total votes, considering cities with at least 10 restaurants.
CREATE OR REPLACE VIEW City_Summary AS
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
    ) AS Online_Delivery_Restaurants
FROM zomato_dataset
GROUP BY City;

SELECT *
FROM City_Summary
WHERE Total_Restaurants >= 10
ORDER BY Total_Votes DESC
LIMIT 10;

-- Q9. Combine restaurants using UNION ALL
-- Question: Combine two result sets:
-- - Restaurants with rating 4.5 or above.
-- - Restaurants with 1,000 or more votes.
-- Display restaurant name, city, rating and votes. Keep duplicates if a restaurant meets both conditions.

SELECT
    RestaurantName,
    City,
    Rating,
    Votes
FROM zomato_dataset
WHERE Rating >= 4.5

UNION ALL

SELECT
    RestaurantName,
    City,
    Rating,
    Votes
FROM zomato_dataset
WHERE Votes >= 1000

ORDER BY Rating DESC;

-- Q10. Final business analysis — Identify the best-performing cities
-- Question: Identify cities that satisfy all these conditions:
-- - At least 10 rated restaurants.
-- - Average rating above the overall dataset average.
-- - Online delivery adoption above 30%.
-- - Display city, total rated restaurants, average rating and delivery percentage.
-- - Rank cities by average rating and show the top 10.

WITH City_Analysis AS (
    SELECT
        City,
        COUNT(Rating) AS Total_Rated_Restaurants,
        AVG(Rating) AS Avg_Rating,
        SUM(
            CASE
                WHEN Has_Online_delivery = 'Yes' THEN 1
                ELSE 0
            END
        ) AS Online_Delivery_Restaurants,
        COUNT(RestaurantID) AS Total_Restaurants
    FROM zomato_dataset
    GROUP BY City
),
Overall_Average AS (
    SELECT AVG(Rating) AS Overall_Avg_Rating
    FROM zomato_dataset
),
Final_Analysis AS (
    SELECT
        ca.City,
        ca.Total_Rated_Restaurants,
        ROUND(ca.Avg_Rating, 2) AS Avg_Rating,
        ROUND(
            ca.Online_Delivery_Restaurants * 100.0 /
            ca.Total_Restaurants,
            2
        ) AS Delivery_Percentage
    FROM City_Analysis AS ca
    CROSS JOIN Overall_Average AS oa
    WHERE ca.Total_Rated_Restaurants >= 10
        AND ca.Avg_Rating > oa.Overall_Avg_Rating
        AND ca.Online_Delivery_Restaurants * 100.0 /
            ca.Total_Restaurants > 30
)
SELECT
    *,
    DENSE_RANK() OVER(
        ORDER BY Avg_Rating DESC
    ) AS City_Rank
FROM Final_Analysis
ORDER BY City_Rank
LIMIT 10;

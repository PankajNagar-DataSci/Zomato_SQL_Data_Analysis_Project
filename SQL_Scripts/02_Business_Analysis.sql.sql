-- SCRIPT: 02_Business_Analysis.sql
-- PURPOSE: Analyse restaurant data to identify business trends and insights

-- Question 1: Which cities have the highest number of restaurants?
-- Business objective: Identify the cities with the largest restaurant presence. This helps understand where the restaurant market is concentrated.

SELECT * FROM zomato_dataset LIMIT 10;

SELECT COUNT(DISTINCT City) AS Total_Cities
FROM zomato_dataset;

SELECT
    City,
    COUNT(RestaurantID) AS Total_Restaurants
FROM zomato_dataset
GROUP BY City
ORDER BY Total_Restaurants DESC
LIMIT 10;


-- Question 2: Which countries have the highest number of restaurants?
-- Business objective: Understand the geographical distribution of restaurants across countries and identify the markets with the largest representation.

SELECT
    CountryCode,
    COUNT(RestaurantID) AS Total_Restaurants
FROM zomato_dataset
GROUP BY CountryCode
ORDER BY Total_Restaurants DESC
LIMIT 10;


-- Question 3: Which cities have the highest average restaurant ratings?
-- Business objective: Identify cities with better average customer ratings and compare customer satisfaction across locations.

SELECT
    City,
    AVG(Rating) AS Avg_Rating,
    COUNT(Rating) AS Rated_Restaurants
FROM zomato_dataset
GROUP BY City
HAVING COUNT(Rating) >= 10
ORDER BY Avg_Rating DESC
LIMIT 10;


-- Question 4: Which localities have the highest number of restaurants?
-- Business objective: Identify restaurant hotspots within cities. This can help businesses understand areas with high restaurant concentration and potential competition.

SELECT
    Locality,
    COUNT(RestaurantID) AS Total_Restaurants
FROM zomato_dataset
GROUP BY Locality
ORDER BY Total_Restaurants DESC
LIMIT 10;   -- One small improvement for later: We can analyse localities city-wise using both City and Locality, because locality names may repeat across different cities.

-- Question 5: What percentage of restaurants offer online delivery?
-- Business objective: Measure online delivery adoption across restaurants and understand how common delivery services are in the dataset.

SELECT
    ROUND(
        SUM(Has_Online_delivery = 'Yes') / COUNT(RestaurantID) * 100,
        2
    ) AS Has_Online_Delivery_Percentage
FROM zomato_dataset;

SELECT
    Has_Online_delivery,
    COUNT(*) AS Total_Restaurants
FROM zomato_dataset
GROUP BY Has_Online_delivery;


-- Question 6: Which cities have the highest online delivery availability?
-- Business objective: Identify cities where online delivery services are more widely adopted.

SELECT
    City,
    ROUND(
        SUM(Has_Online_delivery = 'Yes') / COUNT(RestaurantID) * 100,
        2
    ) AS Has_Online_Delivery_Percentage
FROM zomato_dataset
GROUP BY City
HAVING COUNT(RestaurantID) >= 10
ORDER BY Has_Online_Delivery_Percentage DESC
LIMIT 10;


-- Question 7: What percentage of restaurants offer table booking?
-- Business objective: Understand how widely restaurants provide table reservation facilities.

SELECT
    ROUND(
        SUM(Has_Table_Booking = 'Yes') / COUNT(RestaurantID) * 100,
        2
    ) AS Has_Table_Booking_Percentage
FROM zomato_dataset;

SELECT
    City,
    ROUND(
        SUM(Has_Table_Booking = 'Yes') / COUNT(RestaurantID) * 100,
        2
    ) AS Has_Table_Booking_Percentage
FROM zomato_dataset
GROUP BY City
HAVING COUNT(RestaurantID) >= 10
ORDER BY Has_Table_Booking_Percentage DESC
LIMIT 10;


-- Question 8: Which cuisines are most commonly offered?
-- Business objective: Identify the most popular cuisine categories based on restaurant listings. This can help understand food preferences and market competition.

SELECT
    Cuisines,
    COUNT(Cuisines) AS Cuisines_Count
FROM zomato_dataset
GROUP BY Cuisines
ORDER BY Cuisines_Count DESC
LIMIT 10;


-- Question 9: Which cuisine combinations have the highest average ratings?
-- Business objective: Identify cuisine categories associated with higher customer ratings.

SELECT
    Cuisines,
    ROUND(AVG(Rating),1) AS Avg_Rating,
    COUNT(Rating) AS Rated_Restaurants
FROM zomato_dataset
GROUP BY Cuisines
HAVING COUNT(Rating) >= 10
ORDER BY Avg_Rating DESC
LIMIT 10;


-- Question 10: What is the distribution of restaurant ratings?
-- Business objective: Understand how restaurants are distributed across different rating levels and assess overall customer satisfaction.

SELECT
    Rating,
    COUNT(RestaurantID) AS Total_Restaurants
FROM zomato_dataset
GROUP BY Rating
ORDER BY Rating DESC
LIMIT 10;


-- Question 11: Which restaurants have received the highest number of votes?
-- Business objective: Identify restaurants with the strongest customer engagement and popularity.

SELECT
    RestaurantName,
    City,
    SUM(Votes) AS Total_Votes
FROM zomato_dataset
GROUP BY RestaurantName, City
ORDER BY Total_Votes DESC
LIMIT 10;


-- Question 12: Which restaurants have the highest average ratings, considering customer votes?
-- Business objective: Identify highly rated restaurants that also have a meaningful number of customer votes.

SELECT
    RestaurantName,
    City,
    AVG(Rating) AS Avg_Rating,
    SUM(Votes) AS Total_Customer_Votes
FROM zomato_dataset
GROUP BY RestaurantName, City
HAVING SUM(Votes) >= 500
ORDER BY Avg_Rating DESC
LIMIT 10;


-- Question 13: Which price ranges have the highest number of restaurants?
-- Business objective: Understand how restaurants are distributed across budget, mid-range and premium price categories.

SELECT
    Price_Range,
    COUNT(RestaurantID) AS Total_Restaurants
FROM zomato_dataset
GROUP BY Price_Range
ORDER BY Total_Restaurants DESC
LIMIT 10;


-- Question 14: Which restaurants offer online delivery and table booking together?
-- Business objective: Identify restaurants offering both services.

SELECT
    RestaurantName,
    City
FROM zomato_dataset
WHERE Has_Table_booking = 'Yes'
  AND Has_Online_delivery = 'Yes';


-- Question 15: Which cities have the highest average cost for two?
-- Business objective: Compare dining costs across cities and identify expensive dining markets.

SELECT
    City,
    Currency,
    ROUND(AVG(Average_Cost_for_Two), 2) AS Avg_Cost_For_Two
FROM zomato_dataset
GROUP BY City, Currency
HAVING COUNT(RestaurantID) >= 10
ORDER BY Avg_Cost_For_Two DESC
LIMIT 10;  -- The results reveal an important issue: different countries use different currencies.



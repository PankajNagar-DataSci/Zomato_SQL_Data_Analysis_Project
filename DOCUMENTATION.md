# Zomato SQL Data Analysis Project — Complete Documentation

## 1. Project Introduction

The Zomato SQL Data Analysis Project is an end-to-end data analysis project developed using MySQL.

The project focuses on exploring, cleaning, validating and analysing restaurant data to identify patterns in restaurant distribution, customer ratings, popularity, pricing and service availability.

It demonstrates the practical application of SQL concepts, from basic data exploration to advanced querying techniques and business problem-solving.

**Project Details**

| Attribute | Details |
|---|---|
| Project Name | Zomato SQL Data Analysis |
| Project Type | Data Analytics |
| Database | MySQL |
| SQL Environment | MySQL Workbench |
| Dataset Records | 9,551 |
| Dataset Columns | 17 |
| Main Table | zomato_dataset |
| Supporting Table | country_mapping |

## 2. Project Objectives

The primary objectives of this project were:

- Understand the structure and quality of the restaurant dataset.
- Identify and handle missing, inconsistent and invalid values.
- Explore restaurant distribution across cities and countries.
- Analyse restaurant ratings, customer votes and cuisine preferences.
- Evaluate online delivery and table booking availability.
- Investigate restaurant pricing and price-range distribution.
- Apply advanced SQL concepts to solve business-oriented problems.
- Generate meaningful insights from the available data.

## 3. Dataset Description

The project uses a Zomato restaurant dataset containing 9,551 records and 17 columns.

### Dataset Columns

| Column | Description |
|---|---|
| RestaurantID | Unique identifier of each restaurant |
| RestaurantName | Name of the restaurant |
| CountryCode | Numeric country identifier |
| City | City where the restaurant is located |
| Address | Restaurant address |
| Locality | Restaurant locality |
| LocalityVerbose | Detailed locality information |
| Cuisines | Cuisine types offered |
| Average_Cost_for_two | Average cost for two people |
| Currency | Currency used for the average cost |
| Has_Table_booking | Indicates table booking availability |
| Has_Online_delivery | Indicates online delivery availability |
| Is_delivering_now | Indicates whether the restaurant is currently delivering |
| Switch_to_order_menu | Indicates order-menu availability |
| Price_range | Restaurant price category |
| Rating | Restaurant rating |
| Votes | Number of customer votes |

### Supporting Table: country_mapping

A separate mapping table was created to connect numeric country codes with country names.

This table contains 15 country mappings and is used for country-level analysis through SQL JOIN operations.

## 4. Project Workflow

The project was divided into the following stages:

1. Data exploration and cleaning.
2. Basic business analysis.
3. Advanced SQL querying.
4. Analytical problem-solving.
5. Results interpretation and documentation.

## 5. Data Exploration and Cleaning

**Script:** `01_Data_Exploration_and_Cleaning.sql`

The first stage focused on understanding the dataset and identifying data-quality issues before performing business analysis.

### 5.1 Initial Data Exploration

- Inspected the dataset structure and records.
- Checked the total number of rows and columns.
- Identified distinct cities and other categorical values.
- Examined numerical columns and their distributions.

### 5.2 Duplicate Validation

The `RestaurantID` column was checked for duplicate values.

**Finding:** No duplicate RestaurantID values were identified.

Repeated restaurant names and city combinations were investigated separately because they may represent different branches of the same restaurant.

### 5.3 Missing Value Handling

The following data-quality issues were identified and addressed:

| Column | Issue | Action |
|---|---|---|
| Cuisines | 9 blank values | Replaced with 'Unknown' |
| Average_Cost_for_two | 18 zero values | Replaced with NULL |
| Rating | 1,094 records with Rating = 1 and Votes = 0 | Rating changed to NULL |
| Votes | No missing values | No changes required |

**Important cleaning decision:** Ratings equal to 1 with zero votes were treated as potentially unreliable and changed to NULL. This was an analytical assumption, not proof that those ratings were invalid.

### 5.4 Inconsistent Text Values

The following encoding-related city-name corrections were made:

- `Bras?lia` → `Brasília`
- `S?o Paulo` → `São Paulo`
- `?stanbul` → `İstanbul`

Restaurant names containing question marks were investigated separately. They were not automatically corrected because the intended spelling could not be reliably established.

### 5.5 Numerical Data Validation

- Checked unusually high average-cost values.
- Investigated zero and missing cost values.
- Validated the available price-range categories.
- Examined rating and vote combinations.

High average-cost values were not blindly removed because some represented legitimate amounts in currencies such as Indonesian Rupiah.

### 5.6 Final Data Quality Validation

The final missing-value checks showed:

| Column | Missing Values |
|---|---:|
| Average_Cost_for_two | 18 |
| Rating | 1,094 |
| Votes | 0 |

The dataset was then used for subsequent business analysis.

## 6. Business Analysis

**Script:** `02_Business_Analysis.sql`

This stage focused on answering business-oriented questions using filtering, aggregation and grouping.

The analysis covered the following areas:

| Analysis Area | Business Objective |
|---|---|
| City-wise Restaurant Distribution | Identify cities with the highest number of restaurants |
| Country-wise Distribution | Understand restaurant distribution across countries |
| City Rating Analysis | Identify cities with higher average restaurant ratings |
| Locality Analysis | Find localities with the highest restaurant concentration |
| Online Delivery | Measure overall and city-wise delivery availability |
| Table Booking | Analyse table booking availability |
| Cuisine Analysis | Identify popular cuisine combinations |
| Cuisine Ratings | Compare average ratings across cuisine categories |
| Rating Distribution | Examine the distribution of restaurant ratings |
| Customer Votes | Identify restaurants with the highest votes |
| Restaurant Performance | Find highly rated restaurants with meaningful vote counts |
| Price Range | Understand the distribution of restaurant price categories |
| Service Availability | Identify restaurants offering multiple services |
| Average Cost | Compare average restaurant costs across cities and currencies |

### Key Findings

- India accounts for approximately 90.6% of restaurant records.
- New Delhi has the highest number of restaurants.
- Overall online delivery availability is approximately 25.66%.
- Approximately 12.12% of restaurants offer table booking.
- Price Range 1 represents approximately 46.53% of the dataset.

## 7. Advanced SQL — JOIN Operations

**Script:** `03_Advanced_SQL_JOINS.sql`

JOIN operations were used to combine restaurant information with the supporting country mapping table and to perform more advanced relational analysis.

### Concepts Applied

- INNER JOIN
- LEFT JOIN
- RIGHT JOIN
- SELF JOIN
- JOIN with GROUP BY
- JOIN with HAVING
- Multiple-column JOIN conditions

### Business Applications

- Retrieve restaurant details with country names.
- Identify restaurants without matching country records.
- Identify countries without corresponding restaurant records.
- Find restaurant pairs located in the same city.
- Calculate country-wise restaurant counts.
- Identify countries with more than 100 restaurants.
- Compare average restaurant ratings across countries.

## 8. Advanced SQL — CASE Statements

**Script:** `04_Advanced_SQL_CASE_Statements.sql`

CASE statements were used to create conditional classifications and perform business-oriented categorisation.

### Concepts Applied

- Basic CASE WHEN
- Multiple conditions
- Restaurant engagement categorisation
- Conditional aggregation
- Business performance classification
- Percentage calculations using conditional logic

### Business Applications

- Categorise restaurants based on price range.
- Classify restaurant performance using ratings and votes.
- Categorise restaurants based on customer engagement.
- Calculate restaurant counts across different performance categories.
- Compare service availability across cities.

## 9. Advanced SQL — Subqueries

**Script:** `05_Advanced_SQL_Subqueries.sql`

Subqueries were used to solve problems requiring comparisons against overall, city-level and country-level values.

### Concepts Applied

- Scalar subqueries
- Correlated subqueries
- Subqueries with WHERE
- Subqueries with aggregate functions
- IN operator
- Subqueries with GROUP BY and HAVING
- Alternative approaches using CTEs and JOINs

### Business Applications

- Find restaurants rated above the overall dataset average.
- Identify restaurants performing above their city's average rating.
- Find restaurants with votes above the overall average.
- Identify the highest-rated restaurants in each city.
- Find restaurants located in cities with more than 500 restaurants.
- Identify restaurants with the highest rating in their respective countries.

## 10. Advanced SQL — Common Table Expressions (CTEs)

**Script:** `06_Advanced_SQL_CTEs.sql`

CTEs were used to break complex analytical queries into smaller, more readable and reusable components.

### Concepts Applied

- Single CTEs
- Multiple CTEs
- CTEs with JOIN
- CTEs with GROUP BY
- CTEs with HAVING
- CTEs with CASE
- CTEs with aggregate functions

### Business Applications

- Identify cities with the highest average ratings.
- Find cities with the highest number of restaurants offering online delivery.
- Identify cities meeting multiple rating and delivery conditions.
- Compare city-level performance with country-level performance.
- Categorise restaurants based on their rating difference from their city's average.

## 11. Advanced SQL — Window Functions

**Script:** `07_Advanced_SQL_Window_Functions.sql`

Window functions were used to perform ranking, comparison and cumulative calculations without collapsing individual restaurant records.

### Concepts Applied

| Function | Application |
|---|---|
| ROW_NUMBER() | Return exactly one top-ranked restaurant per city |
| RANK() | Rank restaurants within each city |
| DENSE_RANK() | Rank restaurants without gaps between tied ranks |
| LAG() | Compare a restaurant's rating with the previous restaurant |
| LEAD() | Understand the concept of accessing the next row |
| SUM() OVER() | Calculate cumulative restaurant votes |
| AVG() OVER() | Calculate moving averages and city-level average ratings |

### Business Applications

- Find the top three highest-rated restaurants in each city.
- Identify the highest-rated restaurant in each city.
- Find the second-highest rating in each city.
- Compare consecutive restaurant ratings using LAG().
- Identify the three most popular restaurants in each city based on votes.
- Calculate running totals of votes.
- Calculate three-row moving averages.
- Compare individual restaurant ratings with city averages.

## 12. Advanced SQL — Views and UNION Operations

**Script:** `08_Advanced_SQL_Views_and_UNION.sql`

This stage focused on creating reusable analytical views and combining query results.

### Views

Concepts applied:

- CREATE VIEW
- CREATE OR REPLACE VIEW
- DROP VIEW
- Aggregate functions inside views
- Conditional aggregation
- Window functions inside views

Two analytical views were developed:

**City_Performance_Report**

A reusable city-level report containing:

- Total restaurants
- Average rating
- Total votes
- Online delivery restaurants
- Delivery percentage

**Restaurant_Performance_Report**

A restaurant-level report containing:

- Restaurant name and city
- Restaurant rating
- City average rating
- Rating difference
- Performance category

### UNION and UNION ALL

Concepts applied:

- UNION
- UNION ALL
- Combining multiple SELECT statements
- Removing duplicate rows
- Retaining duplicate rows
- Sorting combined query results

### Business Applications

- Combine excellent-rated and highly popular restaurants.
- Identify restaurants belonging to premium-price or high-rating categories.
- Combine restaurants offering online delivery or table booking.

## 13. SQL Problem-Solving Assessment

**Script:** `09_SQL_Problem_Solving.sql`

The final script brings together the SQL concepts practised throughout the project.

It contains a mixed set of business-oriented SQL problems designed to test the practical application of SQL rather than individual syntax in isolation.

The assessment includes combinations of:

- Filtering and aggregation
- JOIN operations
- Subqueries
- CTEs
- CASE statements
- Window functions
- Ranking and analytical calculations
- Business-focused problem-solving

## 14. Important Analytical Decisions and Limitations

The following considerations were maintained throughout the analysis:

1. Ratings and votes were treated separately. Missing ratings were excluded from rating-based calculations.
2. Cities and countries were often evaluated using minimum restaurant or rated-restaurant thresholds to avoid comparisons based on very small samples.
3. Repeated restaurant names were not automatically treated as duplicate records because they may represent different branches.
4. Restaurant names containing uncertain encoding characters were not blindly corrected.
5. High cost values were retained when they represented legitimate currency amounts.
6. The conversion of ratings equal to 1 with zero votes into NULL was an assumption made during cleaning.
7. Currency values were grouped by currency to avoid misleading direct comparisons between different monetary units.
8. The dataset represents the information available in the source dataset and should not be interpreted as a live representation of current restaurant conditions.

## 15. Final Conclusion

This project demonstrates the practical use of MySQL for data exploration, data cleaning, business analysis and advanced SQL problem-solving.

Starting with raw restaurant data, the project progressed through data-quality validation, exploratory analysis, relational querying, conditional classification, subqueries, CTEs, window functions, reusable views and set operations.

The analysis helped identify patterns in restaurant distribution, customer ratings, popularity, pricing and service availability across different cities and countries.

Beyond writing individual SQL queries, the project focuses on understanding business requirements, selecting appropriate SQL techniques and interpreting query results to derive meaningful insights.

**Project:** Zomato SQL Data Analysis  
**Database:** MySQL  
**SQL Environment:** MySQL Workbench  
**Author:** Pankaj Nagar</

# Zomato SQL Data Analysis Project

**An end-to-end SQL project exploring restaurant data, performing data cleaning, and extracting business insights using MySQL.**

## Project Overview

This project focuses on analysing the Zomato restaurant dataset using MySQL. The objective is to explore restaurant distribution, customer ratings, popularity, pricing, and service availability to identify meaningful business insights.

The project covers the complete SQL workflow, starting from data exploration and cleaning to advanced business analysis and problem-solving.

## Dataset Overview

| Attribute       | Details                   |
| --------------- | ------------------------- |
| Dataset         | Zomato Restaurant Dataset |
| Total Records   | 9,551                     |
| Total Columns   | 17                        |
| Database        | MySQL                     |
| SQL Environment | MySQL Workbench           |

The dataset contains information about restaurant names, locations, cuisines, ratings, votes, average cost, price range, and service availability.

## Project Objectives

- Explore and understand the restaurant dataset.
- Identify and handle missing and inconsistent values.
- Analyse restaurant distribution across cities and countries.
- Evaluate restaurant ratings and customer engagement.
- Investigate pricing patterns and service availability.
- Apply advanced SQL techniques to solve business problems.
- Generate actionable insights through SQL queries.

## Tools & Technologies

- **MySQL:** Data exploration, cleaning, querying and analysis.
- **MySQL Workbench:** SQL development and execution.
- **GitHub:** Project version control and documentation.

## Project Structure

```text
Zomato-SQL-Data-Analysis/
│
├── SQL_Scripts/
│   ├── 01_Data_Exploration_and_Cleaning.sql
│   ├── 02_Business_Analysis.sql
│   ├── 03_Advanced_SQL_JOINS.sql
│   ├── 04_Advanced_SQL_CASE_Statements.sql
│   ├── 05_Advanced_SQL_Subqueries.sql
│   ├── 06_Advanced_SQL_CTEs.sql
│   ├── 07_Advanced_SQL_Window_Functions.sql
│   ├── 08_Advanced_SQL_Views_and_UNION.sql
│   └── 09_SQL_Problem_Solving.sql
│
├── README.md
├── RESULTS.md
└── DOCUMENTATION.md
```

## SQL Concepts Covered&#x20;

| Category                | Concepts                                     |
| ----------------------- | -------------------------------------------- |
| Data Exploration        | SELECT, DISTINCT, COUNT, GROUP BY            |
| Data Cleaning           | NULL handling, UPDATE, data validation       |
| Filtering & Aggregation | WHERE, HAVING, ORDER BY                      |
| Joins                   | INNER JOIN, LEFT JOIN, RIGHT JOIN, SELF JOIN |
| Conditional Logic       | CASE WHEN                                    |
| Subqueries              | Scalar, correlated and nested subqueries     |
| CTEs                    | Single and multiple CTEs                     |
| Window Functions        | ROW_NUMBER, RANK, DENSE_RANK, LAG, LEAD      |
| Analytical Functions    | Running totals, moving averages              |
| Views                   | CREATE VIEW, CREATE OR REPLACE VIEW          |
| Set Operations          | UNION, UNION ALL                             |

## Key Areas of Analysis

1. Restaurant distribution across cities and countries.
2. City-wise restaurant ratings and performance.
3. Online delivery and table booking availability.
4. Popular cuisines and cuisine combinations.
5. Customer engagement through restaurant votes.
6. Restaurant pricing and price-range distribution.
7. Country-level and city-level performance comparisons.
8. Restaurant ranking and rating comparisons.

## Project Results

The analysis identified several important findings:

- India accounts for approximately **90.6%** of the restaurants in the dataset.
- New Delhi has the highest restaurant count in the dataset.
- Overall online delivery availability is approximately **25.66%**.
- Approximately **12.12%** of restaurants offer table booking.
- Price Range 1 represents approximately **46.53%** of all restaurants.

For detailed findings, query outputs and business insights, refer to [RESULTS.md](RESULTS.md).

## Project Documentation

For a detailed explanation of the project methodology, SQL scripts, analytical approach and implementation, refer to [DOCUMENTATION.md](DOCUMENTATION.md).

## Conclusion

This project demonstrates the practical application of SQL in data exploration, data cleaning, analytical querying and business problem-solving. It combines fundamental and advanced SQL concepts to transform raw restaurant data into meaningful business insights.

---

**Project Type:** Data Analytics | SQL | Business Analysis
**Database:** MySQL
**Author:** Pankaj Nagar

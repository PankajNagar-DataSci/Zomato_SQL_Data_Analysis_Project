# Zomato SQL Data Analysis — Results & Business Insights

This document presents the key findings obtained from analysing the Zomato restaurant dataset using MySQL.

**Dataset:** 9,551 restaurant records  
**Database:** MySQL

## 1. Restaurant Distribution

### Country-wise Distribution

- India accounts for **8,652 restaurants**, approximately **90.6%** of the complete dataset.
- The remaining records are distributed across 14 other countries.
- This indicates that the dataset is heavily concentrated in the Indian restaurant market.

### City-wise Distribution

| City | Total Restaurants |
|---|---:|
| New Delhi | 5,473 |
| Gurgaon | 1,118 |
| Noida | 1,080 |

**Business Insight:** Restaurant listings are highly concentrated in the Delhi NCR region, particularly New Delhi, Gurgaon and Noida.

## 2. Restaurant Rating Analysis

### Cities with the Highest Average Ratings

Considering cities with at least 10 rated restaurants:

| City | Average Rating |
|---|---:|
| London | 4.54 |
| Orlando | 4.48 |
| Rest of Hawaii | 4.41 |
| Tampa Bay | 4.41 |
| Bangalore | 4.38 |

**Business Insight:** These cities demonstrate strong average restaurant ratings among locations meeting the minimum sample-size requirement.

### Rating Distribution

- Ratings were analysed to understand the distribution of restaurant performance.
- Restaurants with missing ratings were excluded from rating-based calculations.
- City-level comparisons used a minimum threshold of 10 rated restaurants to reduce the influence of very small samples.

## 3. Online Delivery Analysis

### Overall Online Delivery Availability

**25.66%** of restaurants offer online delivery.

### Cities with Higher Online Delivery Availability

| City | Online Delivery Availability |
|---|---:|
| Chennai | 65% |
| Abu Dhabi | 55% |
| Sharjah | 55% |
| Ahmedabad | 52.38% |
| Jaipur | 50% |
| Nagpur | 50% |

**Business Insight:** Online delivery availability varies considerably across cities. Chennai has the highest adoption among the listed cities.

## 4. Table Booking Analysis

### Overall Table Booking Availability

Approximately **12.12%** of restaurants offer table booking.

### Cities with Higher Table Booking Availability

- Chennai: 65%
- Pune: 65%
- Dubai: 60%

**Business Insight:** Table booking is less widely available than online delivery across the dataset. Some cities show substantially higher adoption.

## 5. Cuisine Analysis

### Most Common Cuisine Combinations

| Cuisine / Combination | Restaurant Count |
|---|---:|
| North Indian | 936 |
| North Indian \| Chinese | 511 |
| Chinese | 354 |
| Fast Food | 354 |

### Highest Average-Rated Cuisine Categories

Considering cuisine categories with at least 10 rated restaurants:

| Cuisine | Average Rating |
|---|---:|
| Modern Indian | 4.35 |
| Indian | 4.25 |
| Seafood | 4.11 |
| Thai | 4.10 |

**Business Insight:** North Indian cuisine has a strong presence in the dataset, while Modern Indian cuisine records the highest average rating among the listed categories.

## 6. Customer Engagement and Popularity

### Restaurants with the Highest Votes

| Restaurant | City | Votes |
|---|---|---:|
| Toit | Bangalore | 10,934 |
| Big Chill | New Delhi | 10,853 |
| Truffles | Bangalore | 9,667 |

**Business Insight:** Vote counts provide an indication of customer engagement and restaurant popularity. Restaurants with high votes can be investigated further alongside their ratings.

## 7. Price Range Analysis

| Price Range | Restaurants | Percentage |
|---|---:|---:|
| 1 | 4,444 | 46.53% |
| 2 | 3,113 | 32.59% |
| 3 | 1,408 | 14.74% |
| 4 | 586 | 6.14% |

**Business Insight:** Nearly 79.12% of restaurants fall within Price Range 1 or 2, indicating that lower-priced categories dominate the dataset.

## 8. Average Cost Analysis

Average cost for two people was compared across cities while grouping by currency and considering cities with at least 10 restaurants.

Selected results:

| City | Currency | Average Cost for Two |
|---|---|---:|
| Jakarta | IDR | 308,437.50 |
| Colombo | LKR | 2,375 |
| Hyderabad | INR | 1,361.11 |
| Pune | INR | 1,337.50 |
| Jaipur | INR | 1,310 |
| Kolkata | INR | 1,272.50 |
| Bangalore | INR | 1,232.50 |

**Business Insight:** Average costs must be interpreted alongside their currencies. Directly comparing raw amounts across different currencies can produce misleading conclusions.

## 9. Additional Analytical Findings

The project also investigated:

- Countries with average restaurant ratings above the overall dataset average.
- Restaurants performing above or below their respective city averages.
- Top-rated restaurants within each city using ranking functions.
- Restaurants with the highest votes within each city.
- City-level performance using reusable SQL views.
- Restaurants offering online delivery, table booking, or both services.

These analyses demonstrate how SQL can be used to move beyond basic aggregation and solve more complex business questions.

## 10. Overall Business Conclusions

1. The dataset has a strong geographical concentration in India, particularly Delhi NCR.
2. Online delivery is more widely available than table booking.
3. Restaurant ratings and service availability differ significantly across cities.
4. North Indian cuisine has the largest representation among the listed cuisine categories.
5. Lower price ranges account for the majority of restaurant listings.
6. Customer votes provide another useful dimension for understanding restaurant popularity.
7. Country and city comparisons require appropriate sample-size thresholds and currency considerations.

---

**Note:** These findings are based on the available dataset and the SQL analysis performed. They represent patterns within this dataset and should not automatically be interpreted as current market conditions.

-- =====================================================================
-- Global E-Commerce Intelligence Dashboard: SQL EDA
-- Dataset: UCI Online Retail II, cleaned (764,249 rows, 1 Dec 2009 to 4 Dec 2011)
-- Tool: MySQL, table retail_cleaned_full
-- =====================================================================

CREATE DATABASE IF NOT EXISTS uk_retail_cleaned_db;
USE uk_retail_cleaned_db;
SHOW TABLES;

/* Check 1: min and max dates (expected 2009-12-01 07:45:00 to 2011-12-04 13:15:00) */
SELECT MIN(InvoiceDate), MAX(InvoiceDate)
FROM retail_cleaned_full;

/* Check 2: date parts of the first row (expected 2009, 12, 1) */
SELECT YEAR(InvoiceDate), MONTH(InvoiceDate), DAY(InvoiceDate) AS Date_
FROM retail_cleaned_full
ORDER BY InvoiceDate
LIMIT 1;

/* Query 1: Monthly revenue trend
   Expected: 25 rows, Dec 2009 678,266.07, Nov 2011 1,137,596.50, Dec 2011 98,637.48 (partial month, data to 4 Dec) */
SELECT Year, Month, ROUND(SUM(`Total Revenue`), 2) AS Revenue
FROM retail_cleaned_full
GROUP BY Year, Month
ORDER BY Year, Month;

/* Query 2: Top 10 countries by revenue (excluding UK) */
SELECT Country, ROUND(SUM(`Total Revenue`), 2) AS Revenue
FROM retail_cleaned_full
WHERE Country <> 'United Kingdom'
GROUP BY Country
ORDER BY Revenue DESC
LIMIT 10;

/* Query 3: Top 10 products by revenue
   Grouped by StockCode, because 621 StockCodes carry more than one description;
   each product is labelled with its most common description.
   Expected: Regency Cakestand 3 Tier 273,617.92 first, ten products total 1,249,848.04 */
WITH desc_count AS (
  SELECT StockCode, TRIM(Description) AS Description,
         ROW_NUMBER() OVER (PARTITION BY StockCode ORDER BY COUNT(*) DESC, TRIM(Description)) AS rn
  FROM retail_cleaned_full
  GROUP BY StockCode, TRIM(Description)
),
labels AS (
  SELECT StockCode, Description FROM desc_count WHERE rn = 1
)
SELECT l.Description, ROUND(SUM(r.`Total Revenue`), 2) AS Revenue
FROM retail_cleaned_full r
JOIN labels l ON l.StockCode = r.StockCode
GROUP BY r.StockCode, l.Description
ORDER BY Revenue DESC
LIMIT 10;

/* Query 4: Revenue by day of week
   Expected: Thursday 3,639,552 is the peak (22.0%), Saturday 9,803 (0.06%) is almost zero */
SELECT DayOfWeek, ROUND(SUM(`Total Revenue`), 2) AS Revenue
FROM retail_cleaned_full
GROUP BY DayOfWeek
ORDER BY CASE DayOfWeek
    WHEN 'Monday' THEN 1
    WHEN 'Tuesday' THEN 2
    WHEN 'Wednesday' THEN 3
    WHEN 'Thursday' THEN 4
    WHEN 'Friday' THEN 5
    WHEN 'Saturday' THEN 6
    WHEN 'Sunday' THEN 7
END;

/* Query 5: Top 10 customers by purchase frequency
   Expected: customer 14911 first with 368 invoices */
SELECT `Customer ID`, COUNT(DISTINCT Invoice) AS Purchase_Frequency
FROM retail_cleaned_full
GROUP BY `Customer ID`
ORDER BY Purchase_Frequency DESC
LIMIT 10;

/* -----------------------------------------
SQL EDA completed
Dataset: UCI Online Retail II, cleaned (764,249 rows, 1 Dec 2009 to 4 Dec 2011)
Tool: MySQL
Analyses performed:
1. Monthly revenue trend
2. Top 10 countries by revenue (excluding UK)
3. Top 10 products by revenue (by StockCode)
4. Revenue by day of week
5. Top 10 customers by purchase frequency
----------------------------------------- */
-- =====================================================================
-- Global E-Commerce Intelligence Dashboard: SQL cohort analysis
-- Table: retail_cleaned_full (764,249 rows, 1 Dec 2009 to 4 Dec 2011)
-- CohortMonth = month of each customer's first purchase (text, e.g. 2009-12)
-- CohortIndex = months since the first purchase month, first month = 1
-- Views: cohort_base -> cohort_retention, revenue_cohort_base -> cohort_avg_revenue
-- =====================================================================

USE uk_retail_cleaned_db;
SHOW TABLES;
DESCRIBE retail_cleaned_full;

SELECT InvoiceDate, CohortMonth
FROM retail_cleaned_full
LIMIT 5;

-- Step 1: CohortIndex on the first 10 rows (a customer's first purchase month has CohortIndex 1)
SELECT `Customer ID`, InvoiceDate, CohortMonth,
       LEFT(InvoiceDate, 7) AS InvoiceMonth,
       PERIOD_DIFF(REPLACE(LEFT(InvoiceDate, 7), '-', ''), REPLACE(CohortMonth, '-', '')) + 1 AS CohortIndex
FROM retail_cleaned_full
LIMIT 10;

-- Step 2: cohort matrix, customers per cohort per month (expected 325 rows)
SELECT CohortMonth,
       PERIOD_DIFF(REPLACE(LEFT(InvoiceDate, 7), '-', ''), REPLACE(CohortMonth, '-', '')) + 1 AS CohortIndex,
       COUNT(DISTINCT `Customer ID`) AS CustomerCount
FROM retail_cleaned_full
GROUP BY CohortMonth, CohortIndex
ORDER BY CohortMonth, CohortIndex;

-- Step 3: save the matrix as a view
CREATE OR REPLACE VIEW cohort_base AS
SELECT CohortMonth,
       PERIOD_DIFF(REPLACE(LEFT(InvoiceDate, 7), '-', ''), REPLACE(CohortMonth, '-', '')) + 1 AS CohortIndex,
       COUNT(DISTINCT `Customer ID`) AS CustomerCount
FROM retail_cleaned_full
GROUP BY CohortMonth, CohortIndex;

SELECT * FROM cohort_base ORDER BY CohortMonth, CohortIndex LIMIT 10;

-- Step 4: retention % using a self-join on the first month of each cohort
CREATE OR REPLACE VIEW cohort_retention AS
SELECT c.CohortMonth, c.CohortIndex, c.CustomerCount,
       c0.CustomerCount AS CohortSize,
       ROUND(c.CustomerCount / c0.CustomerCount * 100, 2) AS RetentionPercent
FROM cohort_base c
JOIN cohort_base c0
  ON c.CohortMonth = c0.CohortMonth AND c0.CohortIndex = 1;

SELECT * FROM cohort_retention ORDER BY CohortMonth, CohortIndex LIMIT 15;

-- Revenue cohort
-- Step 5: base revenue view
CREATE OR REPLACE VIEW revenue_cohort_base AS
SELECT CohortMonth,
       PERIOD_DIFF(REPLACE(LEFT(InvoiceDate, 7), '-', ''), REPLACE(CohortMonth, '-', '')) + 1 AS CohortIndex,
       SUM(`Total Revenue`) AS TotalRevenue,
       COUNT(DISTINCT `Customer ID`) AS CustomerCount
FROM retail_cleaned_full
GROUP BY CohortMonth, CohortIndex;

SELECT * FROM revenue_cohort_base ORDER BY CohortMonth, CohortIndex LIMIT 10;

-- Step 6: average revenue per customer view
CREATE OR REPLACE VIEW cohort_avg_revenue AS
SELECT CohortMonth, CohortIndex, TotalRevenue, CustomerCount,
       ROUND(TotalRevenue / CustomerCount, 2) AS AvgRevenuePerCustomer
FROM revenue_cohort_base;

SELECT * FROM cohort_avg_revenue ORDER BY CohortMonth, CohortIndex LIMIT 10;

-- Check: Dec 2009 cohort (8 rows)
/* Expected cohort_retention:  index 1 = 951 / 951 / 100, index 2 = 333 / 951 / 35.02,
                               index 12 = 472 / 951 / 49.63, index 24 = 386 / 951 / 40.59
   Expected cohort_avg_revenue: index 1 = 951 / 678266.07 / 713.21, index 2 = 333 / 375983.58 / 1129.08,
                               index 12 = 472 / 568619.15 / 1204.70, index 24 = 386 / 442259.21 / 1145.75 */
SELECT 'cohort_retention' AS view_name, CohortIndex,
       CustomerCount AS col_a, CohortSize AS col_b, RetentionPercent AS col_c
FROM cohort_retention
WHERE CohortMonth = '2009-12' AND CohortIndex IN (1, 2, 12, 24)
UNION ALL
SELECT 'cohort_avg_revenue', CohortIndex,
       CustomerCount, ROUND(TotalRevenue, 2), AvgRevenuePerCustomer
FROM cohort_avg_revenue
WHERE CohortMonth = '2009-12' AND CohortIndex IN (1, 2, 12, 24)
ORDER BY view_name, CohortIndex;

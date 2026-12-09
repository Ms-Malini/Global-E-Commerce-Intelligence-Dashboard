-- =====================================================================
-- Global E-Commerce Intelligence Dashboard: SQL RFM analysis
-- Table: retail_cleaned_full (764,249 rows, 1 Dec 2009 to 4 Dec 2011)
-- Scoring rules match the Python notebook exactly:
--   Recency = whole days between the customer's last invoice and the reference date
--   R_score = value-based cut points 18 / 58 / 189.2 / 404 days (5 = most recent)
--   F_score = rank of Frequency (ties split by Customer ID), cut at ranks 1166 / 2331 / 3497 / 4662
--   M_score = rank of Monetary (ties split by Customer ID), cut at the same ranks
--   Segments from the total score: 13+ Champion, 10-12 Loyal Customer,
--   7-9 Potential Loyalist, 5-6 At Risk, 4 or less Lost Customer
-- =====================================================================

USE uk_retail_cleaned_db;
SHOW TABLES;

-- Step 1: reference date (expected 2011-12-04 13:15:00)
SELECT MAX(InvoiceDate) AS Reference_date
FROM retail_cleaned_full;

-- Step 2: rfm_base, one row per customer
CREATE OR REPLACE VIEW rfm_base AS
SELECT `Customer ID`,
       FLOOR(TIMESTAMPDIFF(SECOND, MAX(InvoiceDate),
             (SELECT MAX(InvoiceDate) FROM retail_cleaned_full)) / 86400) AS Recency,
       COUNT(DISTINCT Invoice) AS Frequency,
       ROUND(SUM(`Total Revenue`), 2) AS Monetary
FROM retail_cleaned_full
GROUP BY `Customer ID`;

/* Sanity check (expected 5,828 customers) */
SELECT COUNT(*) AS customers FROM rfm_base;

-- Step 3: rfm_score
CREATE OR REPLACE VIEW rfm_score AS
SELECT `Customer ID`, Recency, Frequency, Monetary,
       CASE WHEN Recency <= 18 THEN 5
            WHEN Recency <= 58 THEN 4
            WHEN Recency <= 189.2 THEN 3
            WHEN Recency <= 404 THEN 2
            ELSE 1 END AS R_score,
       CASE WHEN f_rank <= 1166 THEN 1
            WHEN f_rank <= 2331 THEN 2
            WHEN f_rank <= 3497 THEN 3
            WHEN f_rank <= 4662 THEN 4
            ELSE 5 END AS F_score,
       CASE WHEN m_rank <= 1166 THEN 1
            WHEN m_rank <= 2331 THEN 2
            WHEN m_rank <= 3497 THEN 3
            WHEN m_rank <= 4662 THEN 4
            ELSE 5 END AS M_score
FROM (
  SELECT `Customer ID`, Recency, Frequency, Monetary,
         ROW_NUMBER() OVER (ORDER BY Frequency, `Customer ID`) AS f_rank,
         ROW_NUMBER() OVER (ORDER BY Monetary, `Customer ID`) AS m_rank
  FROM rfm_base
) ranked;

-- Step 4: rfm_final with segments
CREATE OR REPLACE VIEW rfm_final AS
SELECT `Customer ID`, Recency, Frequency, Monetary,
       R_score, F_score, M_score,
       (R_score + F_score + M_score) AS rfm_total,
       CASE WHEN (R_score + F_score + M_score) >= 13 THEN 'Champion'
            WHEN (R_score + F_score + M_score) >= 10 THEN 'Loyal Customer'
            WHEN (R_score + F_score + M_score) >= 7 THEN 'Potential Loyalist'
            WHEN (R_score + F_score + M_score) >= 5 THEN 'At Risk'
            ELSE 'Lost Customer' END AS segment
FROM rfm_score;

-- Step 5: RFM summary
/* Expected customers: Champion 1,275 | Loyal Customer 1,360 | Potential Loyalist 1,452 | At Risk 957 | Lost Customer 784
   Expected revenue: Champion 12,087,548.40 | Loyal 2,802,746.98 | Potential Loyalist 1,172,938.12 | At Risk 364,337.20 | Lost 153,147.82
   (SQL may differ by a few pence because Monetary is rounded per customer) */
SELECT segment,
       COUNT(`Customer ID`) AS customer_count,
       ROUND(AVG(Recency), 2) AS avg_Recency,
       ROUND(AVG(Frequency), 2) AS avg_Frequency,
       ROUND(AVG(Monetary), 2) AS avg_monetary,
       ROUND(SUM(Monetary), 2) AS Total_Revenue
FROM rfm_final
GROUP BY segment
ORDER BY Total_Revenue DESC;


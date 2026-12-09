-- =====================================================================
-- Global E-Commerce Intelligence Dashboard: SQL benchmark analysis
-- Table: retail_cleaned_full (764,249 rows, 1 Dec 2009 to 4 Dec 2011)
-- Country average monthly revenue counts only months with at least one order
-- ex-UK benchmark = simple average of the 38 non-UK countries (the UK skews the average)
-- Reliable = country has 20 or more orders
-- =====================================================================

USE uk_retail_cleaned_db;

-- Step 1: country average monthly revenue vs overall benchmark (UK included)
/* Expected: benchmark 17,540.95; UK 553,501.00 (+3,055.5%), EIRE 23,571.66 (+34.4%),
   Netherlands 22,418.56 (+27.8%), Germany 15,076.07 (-14.1%) */
WITH country_monthly AS (
  SELECT Country, LEFT(InvoiceDate, 7) AS InvoiceMonth, SUM(`Total Revenue`) AS MonthlyRevenue
  FROM retail_cleaned_full
  GROUP BY Country, LEFT(InvoiceDate, 7)
),
country_avg AS (
  SELECT Country, AVG(MonthlyRevenue) AS AvgMonthlyRevenue
  FROM country_monthly
  GROUP BY Country
),
overall_benchmark AS (
  SELECT AVG(AvgMonthlyRevenue) AS Benchmark FROM country_avg
)
SELECT ca.Country,
       ROUND(ca.AvgMonthlyRevenue, 2) AS AvgMonthlyRevenue,
       ROUND(ob.Benchmark, 2) AS Benchmark,
       ROUND(ca.AvgMonthlyRevenue - ob.Benchmark, 2) AS Variance_vs_Benchmark,
       ROUND((ca.AvgMonthlyRevenue - ob.Benchmark) / ob.Benchmark * 100, 1) AS Variance_vs_Benchmark_Pct
FROM country_avg ca
CROSS JOIN overall_benchmark ob
ORDER BY ca.AvgMonthlyRevenue DESC;

-- Step 2: benchmark excluding the UK (the average international market)
/* Expected: ex-UK benchmark 3,436.74; EIRE +585.9%, Netherlands +552.3%, Germany +338.7%,
   France +255.6%, Australia +112.3%, Spain +18.2%, Switzerland +18.2%, Sweden +4.0%, Denmark -6.8% */
WITH country_monthly AS (
  SELECT Country, LEFT(InvoiceDate, 7) AS InvoiceMonth, SUM(`Total Revenue`) AS MonthlyRevenue
  FROM retail_cleaned_full
  GROUP BY Country, LEFT(InvoiceDate, 7)
),
country_avg AS (
  SELECT Country, AVG(MonthlyRevenue) AS AvgMonthlyRevenue
  FROM country_monthly
  GROUP BY Country
),
benchmark_exuk AS (
  SELECT AVG(AvgMonthlyRevenue) AS Benchmark_ExUK
  FROM country_avg
  WHERE Country <> 'United Kingdom'
)
SELECT ca.Country,
       ROUND(ca.AvgMonthlyRevenue, 2) AS AvgMonthlyRevenue,
       ROUND(b.Benchmark_ExUK, 2) AS Benchmark_ExUK,
       ROUND((ca.AvgMonthlyRevenue - b.Benchmark_ExUK) / b.Benchmark_ExUK * 100, 1) AS Variance_vs_ExUK_Pct
FROM country_avg ca
CROSS JOIN benchmark_exuk b
WHERE ca.Country <> 'United Kingdom'
ORDER BY ca.AvgMonthlyRevenue DESC;

-- Step 3: AOV benchmark (ex-UK) with reliability flag
/* Expected: ex-UK AOV benchmark 868.58; Netherlands 2,526.03 (+190.8%, 213 orders),
   Australia 1,885.39 (+117.1%, 89), Denmark 1,640.78 (+88.9%, 41), EIRE 1,124.60 (+29.5%, 524),
   UK -51.6%; 20 countries have 20 or more orders (including the UK) */
WITH country_orders AS (
  SELECT Country,
         SUM(`Total Revenue`) AS Total_Revenue,
         COUNT(DISTINCT Invoice) AS Total_Orders
  FROM retail_cleaned_full
  GROUP BY Country
),
country_aov AS (
  SELECT Country, Total_Revenue, Total_Orders, Total_Revenue / Total_Orders AS AOV
  FROM country_orders
),
aov_benchmark AS (
  SELECT AVG(AOV) AS AOV_Benchmark_ExUK
  FROM country_aov
  WHERE Country <> 'United Kingdom'
)
SELECT ca.Country,
       ca.Total_Orders,
       ROUND(ca.AOV, 2) AS AOV,
       ROUND(b.AOV_Benchmark_ExUK, 2) AS AOV_Benchmark_ExUK,
       ROUND((ca.AOV - b.AOV_Benchmark_ExUK) / b.AOV_Benchmark_ExUK * 100, 1) AS AOV_Variance_Pct,
       CASE WHEN ca.Total_Orders >= 20 THEN 'True' ELSE 'False' END AS Reliable
FROM country_aov ca
CROSS JOIN aov_benchmark b
ORDER BY ca.AOV DESC;

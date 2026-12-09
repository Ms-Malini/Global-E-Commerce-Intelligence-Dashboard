-- =====================================================================
-- Global E-Commerce Intelligence Dashboard: SQL variance analysis
-- Table: retail_cleaned_full (764,249 rows, 1 Dec 2009 to 4 Dec 2011)
-- Monthly revenue with month-over-month (MoM) and year-over-year (YoY) variance
-- Dec 2011 is a partial month (data to 4 Dec), so its drop is not a real decline
-- =====================================================================

USE uk_retail_cleaned_db;
SHOW TABLES;
DESCRIBE retail_cleaned_full;

/* Expected: 25 rows
   Dec 2009: revenue 678,266.07, no MoM or YoY
   Jan 2010: MoM -21.44
   Dec 2010: MoM -51.10, YoY -16.59
   Nov 2011: revenue 1,137,596.50, MoM +13.42, YoY -1.68
   Dec 2011: revenue 98,637.48, about -91.3% MoM and -82.6% YoY (partial month) */
WITH m AS (
  SELECT LEFT(InvoiceDate, 7) AS YearMonth,
         SUM(`Total Revenue`) AS Revenue
  FROM retail_cleaned_full
  GROUP BY LEFT(InvoiceDate, 7)
)
SELECT YearMonth,
       ROUND(Revenue, 2) AS Revenue,
       ROUND(LAG(Revenue) OVER w, 2) AS PrevMonthRevenue,
       ROUND(Revenue - LAG(Revenue) OVER w, 2) AS MoM_Variance,
       ROUND((Revenue / LAG(Revenue) OVER w - 1) * 100, 2) AS MoM_Variance_Pct,
       ROUND(LAG(Revenue, 12) OVER w, 2) AS SameMonthLastYear,
       ROUND(Revenue - LAG(Revenue, 12) OVER w, 2) AS YoY_Variance,
       ROUND((Revenue / LAG(Revenue, 12) OVER w - 1) * 100, 2) AS YoY_Variance_Pct,
       CASE WHEN YearMonth = '2011-12' THEN 'Partial month (data to 4 Dec)' ELSE '' END AS Note
FROM m
WINDOW w AS (ORDER BY YearMonth)
ORDER BY YearMonth;

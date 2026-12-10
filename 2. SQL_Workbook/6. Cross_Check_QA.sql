USE uk_retail_cleaned_db;

WITH tot AS (
  SELECT SUM(`Total Revenue`) AS rev,
         COUNT(DISTINCT `Customer ID`) AS customers,
         COUNT(DISTINCT Invoice) AS invoices,
         SUM(CASE WHEN Country = 'United Kingdom' THEN `Total Revenue` END) AS uk_rev
  FROM retail_cleaned_full
),
m AS (
  SELECT LEFT(InvoiceDate, 7) AS ym, SUM(`Total Revenue`) AS rev
  FROM retail_cleaned_full
  GROUP BY LEFT(InvoiceDate, 7)
),
first_month AS (
  SELECT `Customer ID`, MIN(LEFT(InvoiceDate, 7)) AS cohort
  FROM retail_cleaned_full
  GROUP BY `Customer ID`
),
dec09 AS (
  SELECT `Customer ID` FROM first_month WHERE cohort = '2009-12'
),
act AS (
  SELECT LEFT(t.InvoiceDate, 7) AS ym,
         COUNT(DISTINCT t.`Customer ID`) AS active,
         SUM(t.`Total Revenue`) AS rev
  FROM retail_cleaned_full t
  JOIN dec09 d ON d.`Customer ID` = t.`Customer ID`
  GROUP BY LEFT(t.InvoiceDate, 7)
),
c AS (
  SELECT Country,
         SUM(`Total Revenue`) / COUNT(DISTINCT Invoice) AS aov,
         COUNT(DISTINCT Invoice) AS orders
  FROM retail_cleaned_full
  GROUP BY Country
),
bm AS (
  SELECT x.bench,
         (MAX(CASE WHEN c.Country = 'Netherlands' THEN c.aov END) / x.bench - 1) * 100 AS nl,
         (MAX(CASE WHEN c.Country = 'EIRE' THEN c.aov END) / x.bench - 1) * 100 AS eire,
         (MAX(CASE WHEN c.Country = 'United Kingdom' THEN c.aov END) / x.bench - 1) * 100 AS uk
  FROM c
  CROSS JOIN (SELECT AVG(aov) AS bench FROM c WHERE Country <> 'United Kingdom') x
  GROUP BY x.bench
),
cust AS (
  SELECT `Customer ID`,
         COUNT(DISTINCT Invoice) AS freq,
         SUM(`Total Revenue`) AS mon,
         FLOOR(TIMESTAMPDIFF(SECOND, MAX(InvoiceDate), (SELECT MAX(InvoiceDate) FROM uk_retail_cleaned_db.retail_cleaned_full)) / 86400) AS rec
  FROM retail_cleaned_full
  GROUP BY `Customer ID`
),
ranked AS (
  SELECT `Customer ID`, rec,
         ROW_NUMBER() OVER (ORDER BY freq, `Customer ID`) AS fr,
         ROW_NUMBER() OVER (ORDER BY mon, `Customer ID`) AS mr
  FROM cust
),
scored AS (
  SELECT `Customer ID`,
         CASE WHEN rec <= 18 THEN 5 WHEN rec <= 58 THEN 4 WHEN rec <= 189.2 THEN 3 WHEN rec <= 404 THEN 2 ELSE 1 END AS r_score,
         CASE WHEN fr <= 1166 THEN 1 WHEN fr <= 2331 THEN 2 WHEN fr <= 3497 THEN 3 WHEN fr <= 4662 THEN 4 ELSE 5 END AS f_score,
         CASE WHEN mr <= 1166 THEN 1 WHEN mr <= 2331 THEN 2 WHEN mr <= 3497 THEN 3 WHEN mr <= 4662 THEN 4 ELSE 5 END AS m_score
  FROM ranked
),
seg AS (
  SELECT CASE WHEN r_score + f_score + m_score >= 13 THEN 'Champion'
              WHEN r_score + f_score + m_score >= 10 THEN 'Loyal Customer'
              WHEN r_score + f_score + m_score >= 7 THEN 'Potential Loyalist'
              WHEN r_score + f_score + m_score >= 5 THEN 'At Risk'
              ELSE 'Lost Customer' END AS segment,
         COUNT(*) AS cnt
  FROM scored
  GROUP BY 1
)
SELECT 1 AS q_no, 'Total revenue' AS question, CONCAT('£', FORMAT(rev, 2)) AS answer FROM tot
UNION ALL SELECT 2, 'Total customers', FORMAT(customers, 0) FROM tot
UNION ALL SELECT 3, 'Total invoices', FORMAT(invoices, 0) FROM tot
UNION ALL SELECT 4, 'AOV', CONCAT('£', FORMAT(rev / invoices, 2)) FROM tot
UNION ALL SELECT 5, 'UK revenue', CONCAT('£', FORMAT(uk_rev, 2)) FROM tot
UNION ALL SELECT 6, 'Nov 2011 revenue', CONCAT('£', FORMAT(rev, 2)) FROM m WHERE ym = '2011-11'
UNION ALL SELECT 7, 'Nov 2011 MoM', CONCAT(IF(a.rev >= b.rev, '+', ''), ROUND((a.rev / b.rev - 1) * 100, 2), '%') FROM m a JOIN m b ON a.ym = '2011-11' AND b.ym = '2011-10'
UNION ALL SELECT 8, 'Nov 2011 YoY', CONCAT(IF(a.rev >= b.rev, '+', ''), ROUND((a.rev / b.rev - 1) * 100, 2), '%') FROM m a JOIN m b ON a.ym = '2011-11' AND b.ym = '2010-11'
UNION ALL SELECT 9, 'Dec 2010 YoY', CONCAT(IF(a.rev >= b.rev, '+', ''), ROUND((a.rev / b.rev - 1) * 100, 2), '%') FROM m a JOIN m b ON a.ym = '2010-12' AND b.ym = '2009-12'
UNION ALL SELECT 10, 'Dec 2009 cohort size', FORMAT(COUNT(*), 0) FROM dec09
UNION ALL SELECT 11, 'Dec 2009 retention, months 2 / 12 / 24',
  CONCAT(ROUND(MAX(CASE WHEN ym = '2010-01' THEN active END) / (SELECT COUNT(*) FROM dec09) * 100, 2), '% / ',
         ROUND(MAX(CASE WHEN ym = '2010-11' THEN active END) / (SELECT COUNT(*) FROM dec09) * 100, 2), '% / ',
         ROUND(MAX(CASE WHEN ym = '2011-11' THEN active END) / (SELECT COUNT(*) FROM dec09) * 100, 2), '%')
  FROM act
UNION ALL SELECT 12, 'Dec 2009 revenue per active customer, months 1 / 2 / 12',
  CONCAT('£', FORMAT(MAX(CASE WHEN ym = '2009-12' THEN rev / active END), 2), ' / £',
         FORMAT(MAX(CASE WHEN ym = '2010-01' THEN rev / active END), 2), ' / £',
         FORMAT(MAX(CASE WHEN ym = '2010-11' THEN rev / active END), 2))
  FROM act
UNION ALL SELECT 13, 'Ex-UK AOV benchmark; Netherlands / EIRE / UK',
  CONCAT('£', FORMAT(bench, 2), '; ',
         IF(nl >= 0, '+', ''), ROUND(nl, 1), '% / ',
         IF(eire >= 0, '+', ''), ROUND(eire, 1), '% / ',
         IF(uk >= 0, '+', ''), ROUND(uk, 1), '%')
  FROM bm
UNION ALL SELECT 14, 'Countries with 20+ orders', CAST(SUM(orders >= 20) AS CHAR) FROM c
UNION ALL SELECT 15, 'RFM segment counts', GROUP_CONCAT(CONCAT(segment, ': ', FORMAT(cnt, 0)) ORDER BY cnt DESC SEPARATOR ', ') FROM seg
ORDER BY q_no;
# Global E-Commerce Intelligence Dashboard

![Python](https://img.shields.io/badge/Python-3776AB?style=for-the-badge&logo=python&logoColor=white)
![MySQL](https://img.shields.io/badge/MySQL-4479A1?style=for-the-badge&logo=mysql&logoColor=white)
![Excel](https://img.shields.io/badge/Microsoft_Excel-217346?style=for-the-badge&logo=microsoft-excel&logoColor=white)
![Power BI](https://img.shields.io/badge/Power_BI-F2C811?style=for-the-badge&logo=powerbi&logoColor=black)

End-to-end cohort, variance, and benchmark analysis of 1M+ online retail transactions, built and cross-validated across **Python, MySQL, Excel, and Power BI**.

🔗 [**Explore the Live Interactive Power BI Dashboard**](https://app.powerbi.com/view?r=eyJrIjoiZGM0ODY5YzEtOTc3Mi00ODVlLWE2NjItMjdmNGI4NjE1ZmY3IiwidCI6IjRhZDU4OTM5LTgwYzItNDI1Ny04MGFkLTg2NDk1ZWQyNTY2MyJ9) *(Start on the Navigator page; its buttons lead to each analysis page)*

## At a Glance

* **Scale:** Built on **764,249 cleaned transactions** representing **£16.58M** in revenue across **5,828 customers** and **39 countries** (1 Dec 2009 to 4 Dec 2011)

* **Cross-Tool Match (15 of 15):** The same 15 analytical questions are answered independently in Python, MySQL, Excel, and Power BI, and all 15 answers match

* **Data Quality Catch:** Identified and fixed a `dd-mm-yyyy` vs. `mm-dd-yyyy` date-parsing swap in the raw CSV that had turned a **-1.68%** year-on-year change in Nov 2011 into an apparent **+13.6%**

* **Revenue Concentration:** **Champions** represent **21.9%** of customers but generate **72.9%** of total revenue; **EIRE's** revenue is driven by just two wholesale accounts (**98.1%**), and **Australia's** 2011 surge comes from a single customer (**90.8%**)

## Dashboard Preview

| Navigator | Executive Summary |
| :---: | :---: |
| ![Navigator](Images/1_Navigator.png) | ![Executive Summary](Images/2_Executive_Summary.png) |

| Cohort Analysis | Variance Analysis |
| :---: | :---: |
| ![Cohort Analysis](Images/3_Cohort_Analysis.png) | ![Variance Analysis](Images/4_Variance_Analysis.png) |

| Benchmark Comparison |
| :---: |
| ![Benchmark Comparison](Images/5_Benchmark_Comparison.png) |

## Core Business Questions

1. **Variance Analysis:** Where does revenue originate, and how strongly do seasonal peaks drive performance?

2. **Cohort Analysis:** How effectively do newly acquired customers retain and expand spend after their first purchase?

3. **Benchmark Analysis:** Which international markets and products outperform or lag against the ex-UK benchmark?

4. **RFM Segmentation:** Which customer segments drive revenue, and how concentrated is it?

## Key Findings

### 1. Revenue & Seasonality

| Metric | Value |
| :--- | :--- |
| **Total Revenue** | £16,580,718.53 |
| **Total Invoices** | 36,075 |
| **Unique Customers** | 5,828 |
| **Average Order Value (AOV)** | £459.62 |
| **Active Countries** | 39 |

* **Geographic Split:** The UK generates **£13,837,525.10 (83.5%)** of total revenue; the next 10 countries combined contribute **£2,377,544.26 (14.3%)**

* **Autumn Peak:** Revenue peaks consistently every autumn: **Nov 2010 (£1,157,024)** and **Nov 2011 (£1,137,596)** are the top two months on record. Nov 2011 revenue increased **13.42% month-on-month** over October 2011, but remained **1.68% below** November 2010

* **Day-of-Week Pattern:** **Thursday** is the highest-revenue trading day (**£3,639,552 / 22.0%**), while **Saturday** contributes just **0.06%** of revenue (**£9,803**)

* **Product Leaders:** The top 10 products account for **£1,249,848.04 (7.5%)** of revenue, led by *Regency Cakestand 3 Tier* (**£273,617.92**) and *White Hanging Heart T-Light Holder* (**£245,468.12**)

### 2. Customer Segmentation (RFM)

* **Pareto Concentration:** **Champions** drive **72.9%** of revenue (**£12.09M**) from just **21.9%** of the customer base, while the top 5 individual buyers account for **11.5%** of all revenue

* **Purchase Frequency:** **28.1% (1,635)** of customers made only a single purchase; the median customer placed **3 orders**

| Segment | Customers | Share of Customers | Share of Revenue |
| :--- | :---: | :---: | :---: |
| **Champion** | 1,275 | 21.9% | 72.9% |
| **Loyal Customer** | 1,360 | 23.3% | 16.9% |
| **Potential Loyalist** | 1,452 | 24.9% | 7.1% |
| **At Risk** | 957 | 16.4% | 2.2% |
| **Lost Customer** | 784 | 13.5% | 0.9% |

### 3. Cohort Retention & Spend Expansion

* **Baseline Cohort (Dec 2009):** Of the **951** initial customers, **35.0%** returned in Month 2, rising to **49.6%** during the Month 12 holiday peak (Nov 2010) and **40.6%** in Month 24 (Nov 2011)

* **Subsequent Cohorts:** Cohorts acquired from 2010 onward stabilized at lower Month 2 retention rates (**16% to 32%**)

* **Account Expansion:** Retained Dec 2009 buyers nearly doubled their spend per active customer over time, rising from **£713** in Month 1 to **£1,205** in Month 12 and **£1,419** in Month 23 (the top 5 accounts drive **27.1%** of cohort revenue in Months 22 to 24)

### 4. Year-over-Year Variance (Jan to Nov, Like-for-Like)

* **UK Softness:** UK revenue declined **3.7%** YoY in 2011 (**£6,201,496**)

* **Concentration in Australia:** Australia rose **+366.1%** YoY, but a single customer (`12415`) accounts for **£124,565 (90.8%)** of Australia's **£137,138** Jan to Nov 2011 revenue

* **Product Shifts:** *Regency Cakestand* (**-11.2%**) and *White Hanging Heart* (**-31.8%**) declined YoY, while *Party Bunting* grew **+98.6%**

### 5. International Benchmark (Ex-UK)

* **AOV Benchmark (£868.58):** Calculated as an unweighted average of country-level AOVs across all 38 non-UK countries (not a transaction-weighted average). Separately, countries with fewer than 20 orders are flagged as unreliable for market-level interpretation (**20 of 39 countries**, including the UK, meet the **at least 20 orders** threshold). Among reliable markets, the **Netherlands** leads at **£2,526 AOV (+190.8%** vs. benchmark), whereas the **UK** sits **51.6% below** the ex-UK AOV benchmark

* **EIRE Concentration:** **EIRE** exceeds the ex-UK monthly revenue benchmark (**£3,436.74**) by **+585.9%**, yet sits only **+29.5%** above the AOV benchmark; two wholesale accounts (`14156` and `14911`) generate **98.1%** of its revenue

## Architecture & Data Pipeline

```text
Raw CSV (UCI Online Retail II, 1,048,575 rows)
    |
    v
Python (pandas, matplotlib, seaborn)
    |-- Data cleaning
    |-- EDA
    |-- RFM analysis
    |-- Cohort analysis
    |-- Variance analysis
    |-- Benchmark analysis
    |
    v
Cleaned dataset (764,249 rows)
    |
    |-- MySQL: Analytical queries, views and QA validation
    |-- Excel: Power Query, Data Model, PivotTables and Power Pivot DAX
    |-- Power BI: DimDate table, DAX measures and a 5-page interactive report
```

## Data Cleaning Summary

A total of **284,326 rows (27.1%)** were removed during preprocessing (`1,048,575 - 764,249 = 284,326`)

| Cleaning Step | Rows Remaining | Rows Removed | Notes |
| :--- | ---: | ---: | :--- |
| Raw CSV | 1,048,575 | — | Capped at Excel's row limit (ends 4 Dec 2011 13:15) |
| Missing Customer ID | 811,893 | 236,682 | Required for customer-level RFM and cohort tracking |
| Exact Duplicates | 785,599 | 26,294 | Removed identical line items |
| Quantity / Price <= 0 | 767,369 | 18,230 | 18,160 negative-quantity rows (returns/cancellations) + 70 zero-price rows |
| Reversed Mega-Order | 767,368 | 1 | Invoice `541431` (74,215 jars) fully reversed by `C541433` |
| Test & Non-Product Lines | 764,824 | 2,544 | Test and non-product entries (`TEST001`/`TEST002`, postage, charges, samples) |
| Unspecified Countries | 764,249 | 575 | Removed unspecified and European Community |

## Data Quality Case Study: The Swapped Day/Month Bug

Raw dates in the source CSV were stored in `dd-mm-yyyy` format, but an initial month-first parse inverted every date where `day <= 12`. This produced **18,991 rows** with phantom dates between Jan and Nov 2009 (prior to the 1 Dec 2009 dataset start, all falling on day 12) and caused monthly totals to disagree across tools.

Enforcing explicit `%d-%m-%Y %H:%M` parsing, backing up the MySQL table, loading the corrected dataset into a staging table for verification before swapping it in, and refreshing Power BI resolved the discrepancy, turning an apparent **+13.6%** Nov 2011 YoY increase into the true **-1.68%** decline.

## Cross-Tool Validation & QA

To guarantee analytical integrity, **15 benchmark questions** were solved independently across Python, MySQL, Excel, and Power BI using identical definitions, filters, and rounding. All 15 answers match across the four tools.

### Note on RFM Alignment

An initial Excel build using `PERCENTILE` cut-offs gave all 1,635 one-order buyers a Frequency score of `1`, so its segment counts differed from Python and MySQL (`Champion: 1,234`, `Lost: 958`). The cause was tied values at percentile boundaries. The rebuilt Power Query pipeline breaks those ties by `CustomerID`, which moved 469 one-order buyers to Frequency score `2` and brought Excel into line with Python and MySQL on all 5,828 customers (`Champion: 1,275`, `Lost: 784`).

| # | Validation Question | Verified Answer | Python | MySQL | Excel | Power BI |
| :---: | :--- | ---: | :---: | :---: | :---: | :---: |
| 1 | Total revenue | £16,580,718.53 | ✓ | ✓ | ✓ | ✓ |
| 2 | Total customers | 5,828 | ✓ | ✓ | ✓ | ✓ |
| 3 | Total invoices | 36,075 | ✓ | ✓ | ✓ | ✓ |
| 4 | Average Order Value | £459.62 | ✓ | ✓ | ✓ | ✓ |
| 5 | UK revenue | £13,837,525.10 | ✓ | ✓ | ✓ | ✓ |
| 6 | Nov 2011 revenue | £1,137,596.50 | ✓ | ✓ | ✓ | ✓ |
| 7 | Nov 2011 MoM growth | +13.42% | ✓ | ✓ | ✓ | ✓ |
| 8 | Nov 2011 YoY growth | -1.68% | ✓ | ✓ | ✓ | ✓ |
| 9 | Dec 2010 YoY growth | -16.59% | ✓ | ✓ | ✓ | ✓ |
| 10 | Dec 2009 cohort size | 951 | ✓ | ✓ | ✓ | ✓ |
| 11 | Dec 2009 retention (M2 / M12 / M24) | 35.02% / 49.63% / 40.59% | ✓ | ✓ | ✓ | ✓ |
| 12 | Dec 2009 rev/active customer (M1 / M2 / M12) | £713.21 / £1,129.08 / £1,204.70 | ✓ | ✓ | ✓ | ✓ |
| 13 | Ex-UK AOV benchmark (NL / EIRE / UK) | £868.58 (+190.8% / +29.5% / -51.6%) | ✓ | ✓ | ✓ | ✓ |
| 14 | Reliable countries (at least 20 orders) | 20 | ✓ | ✓ | ✓ | ✓ |
| 15 | RFM counts (Pot. Loyalist / Loyal / Champ / At Risk / Lost) | 1,452 / 1,360 / 1,275 / 957 / 784 | ✓ | ✓ | ✓ | ✓ |

**Where to verify in the files:**

* **Python:** Final cells of `Global_E-Commerce_Intelligence_Dashboard_python.ipynb`

* **MySQL:** `2. SQL_Workbook/6. Cross_Check_QA.sql`

* **Excel:** Dedicated `Answers` tab inside each analysis workbook (`Variance`, `Cohort`, `RFM`, `Benchmark`), plus `01. EDA` and `06. RFM_Power_Query_Fixed` for the EDA and the corrected RFM pipeline

* **Power BI:** DAX query view and `RFM_Analysis` page inside the `.pbix` file

## Data & Methodology Notes

### Dataset Scope & Partial Months

The source CSV captures 1,048,575 of the 1,067,371 UCI rows (ending 4 Dec 2011 13:15). Because Dec 2011 is partial, country and product YoY comparisons evaluate Jan to Nov like-for-like. The Dec 2009 cohort includes pre-existing buyers active at dataset start.

### Gross vs. Net Revenue

Rows without a Customer ID (22.57% of raw rows; £3,129,552.71, or 15.3% of raw positive-sales revenue) and 18,160 negative-quantity returns/cancellations were excluded, so reported figures reflect gross revenue from identified customers.

### Product & Edge-Case Handling

Products are grouped by `StockCode` using the most frequent description (621 codes have multiple descriptions). Genuine bulk orders (Customer `13902` in Denmark, 12k to 19k units at £0.10) and minor non-product rows (`247 CARRIAGE` and `5 Discount` rows totaling £12,893.89 / 0.08%) were retained to preserve cross-tool totals; one possibly genuine product row (`DOTCOMGIFTSHOP TEA TOWEL`) was removed by the `dotcom` keyword filter and left as is, so totals stay identical across tools.

### RFM Scoring Mechanics

Scored against the snapshot `2011-12-04 13:15`, with Recency measured in whole days. Recency cut points are `18, 58, 189.2, 404` days. Quintile rank thresholds are `1166, 2331, 3497, 4662`. Frequency ties are broken deterministically by `CustomerID`.
- 1,635 one-order buyers tie on Frequency, so the tie-break splits them across scores 1 and 2 (469 get score 2), keeping Python, MySQL and Excel identical

- 196 customers share a Monetary value with another customer, but no tied group is split across quintiles, so Monetary scores split 1,166 / 1,165 / 1,166 / 1,165 / 1,166 without a tie-break

### Benchmark Reliability Flag

The ex-UK AOV benchmark (£868.58) is calculated as an unweighted average of country-level AOVs across all 38 non-UK countries. Separately, countries with fewer than 20 orders (such as Lebanon, Thailand, Israel, and Singapore) are flagged as unreliable for market-level interpretation, while the reliability threshold itself is **at least 20 orders** (met by **20 of 39 countries**, including the UK).

## Repository Structure

```text
Global-E-Commerce-Intelligence-Dashboard/
│
├── Images/
│   ├── 1_Navigator.png
│   ├── 2_Executive_Summary.png
│   ├── 3_Cohort_Analysis.png
│   ├── 4_Variance_Analysis.png
│   └── 5_Benchmark_Comparison.png
│
├── 1. Python_Workbook/
│   ├── Global_E-Commerce_Intelligence_Dashboard_python.ipynb
│   ├── benchmark_country_aov.csv
│   ├── benchmark_country_monthly.csv
│   ├── cohort_avg_revenue_per_customer.csv
│   ├── cohort_customer_counts.csv
│   ├── cohort_retention_percent.csv
│   ├── cohort_revenue.csv
│   ├── rfm_segments.csv
│   ├── chart1_monthly_revenue.png
│   ├── chart2_top_countries.png
│   ├── chart3_top_products.png
│   ├── chart4_day_of_week.png
│   ├── chart5_purchase_frequency.png
│   ├── cohort_avg_revenue_per_customer.png
│   ├── cohort_retention_heatmap.png
│   ├── rfm_revenue_by_segment.png
│   ├── rfm_segments.png
│   ├── variance_country_2011.png
│   ├── variance_country_split.png
│   ├── variance_monthly_trend.png
│   ├── variance_product_2011.png
│   └── variance_yoy_trend.png
│
├── 2. SQL_Workbook/
│   ├── 0. Create_Table.sql
│   ├── 1. EDA_5_Queries_in_SQL.sql
│   ├── 2. RFM_Queries_in_SQL.sql
│   ├── 3. Cohort_Analysis_in_SQL.sql
│   ├── 4. Variance_Analysis_in_SQL.sql
│   ├── 5. Benchmark_Analysis_in_SQL.sql
│   └── 6. Cross_Check_QA.sql
│
├── 4. PowerBI_Workbook/
│   └── Global E-Commerce Intelligence Dashboard_Malini_S.pbix
│
├── LICENSE
├── requirements.txt
└── README.md
```

* **Python and SQL workbooks:** Stored in this GitHub repository (including the Python CSV exports and chart PNGs in `1. Python_Workbook/`)

* **Power BI workbook:** Stored in this GitHub repository, alongside the published interactive report linked above

* **Six Excel solution workbooks and the cleaned transaction dataset:** Stored on OneDrive due to file size

## Data & Excel Workbooks

The cleaned transaction dataset (`07. 1_retail_cleaned_full_fixed.zip`, 764,249 rows) and the six Excel solution workbooks (about 440 MB in total) are shared through OneDrive:

🔗 [**Access the project data and Excel workbooks**](https://1drv.ms/f/c/6b8b63f7f6e7bdb0/IgCrj_fqdktHR7GybGmsfU6qAZVGRuHq9QE3fQpF8uFuk9U?e=KthLbc)

## How to Reproduce

1. **Download Raw Data:** Obtain the *Online Retail II* dataset from the [UCI Machine Learning Repository](https://archive.ics.uci.edu/dataset/502/online+retail+ii), merge both sheets, and save as `retail_online_data.csv` in the notebook directory. The UCI file has 1,067,371 rows across two sheets, and this project uses the first 1,048,575 rows in sheet order (Excel's row limit, ending 4 Dec 2011 13:15). To match every figure here, keep exactly those rows, for example with `df = df.iloc[:1048575]` after concatenating both sheets in order.

2. **Run Python Pipeline:**

   ```bash
   pip install -r requirements.txt
   ```

   Tested with Python 3.11.4. Open `Global_E-Commerce_Intelligence_Dashboard_python.ipynb` and select **Kernel → Restart & Run All**.

3. **Run MySQL Scripts:** Download `07. 1_retail_cleaned_full_fixed.zip` from the OneDrive folder above and extract `1_retail_cleaned_full_fixed.csv`. Run `0. Create_Table.sql` to create the database and table, import the CSV into `uk_retail_cleaned_db.retail_cleaned_full` (MySQL Workbench: right-click the table, then Table Data Import Wizard), and execute the scripts in `2. SQL_Workbook/` sequentially (`1` through `6`).

## License

Code and documentation: MIT License (see `LICENSE`). The Online Retail II dataset belongs to its original publishers (UCI Machine Learning Repository) and keeps its own license.

## Author

**Malini S** | [GitHub](https://github.com/Ms-Malini) | [LinkedIn](https://www.linkedin.com/in/malini-dsai/)

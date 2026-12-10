-- 0. Create_Table.sql
-- Creates the database and table used by scripts 1 to 6.
-- After running this, import 1_retail_cleaned_full_fixed.csv into the table
-- (MySQL Workbench: right-click the table, Table Data Import Wizard).
-- InvoiceDate is stored as text in YYYY-MM-DD HH:MM:SS format, so MAX(InvoiceDate) sorts correctly.

CREATE DATABASE IF NOT EXISTS uk_retail_cleaned_db;
USE uk_retail_cleaned_db;

CREATE TABLE IF NOT EXISTS retail_cleaned_full (
  `Invoice` int DEFAULT NULL,
  `StockCode` text,
  `Description` text,
  `Quantity` int DEFAULT NULL,
  `InvoiceDate` text,
  `Price` double DEFAULT NULL,
  `Customer ID` int DEFAULT NULL,
  `Country` text,
  `Total Revenue` double DEFAULT NULL,
  `Year` int DEFAULT NULL,
  `Month` int DEFAULT NULL,
  `DayOfWeek` text,
  `CohortMonth` text
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- =====================================================================
-- Project 4, Day 9: SQL on Intl_Sales (DB Browser for SQLite)
-- Real data: Chen, D. (2015). Online Retail [Dataset]. UCI Machine
-- Learning Repository. https://doi.org/10.24432/C5BW33 (CC BY 4.0)
-- Table: Intl_Sales (imported from Intl_Sales.csv)
-- Column names with spaces need "double quotes", e.g. "Line Sales".
-- Run ONE query at a time: click inside it, then Cmd + Return
-- (or select the query and press the play button / Cmd + R).
-- =====================================================================

-- Q1. Look at the first 10 rows.
SELECT *
FROM Intl_Sales
LIMIT 10;

-- Q2. How many rows were imported? (expect 46341)
SELECT COUNT(*) AS rows_loaded
FROM Intl_Sales;

-- Q3. How many lines of each Line Type?
SELECT "Line Type", COUNT(*) AS lines
FROM Intl_Sales
GROUP BY "Line Type"
ORDER BY lines DESC;

-- Q4. Headline KPIs on Sale lines: sales, orders, average order value, units.
SELECT ROUND(SUM("Line Sales"), 2)                                  AS sales,
       COUNT(DISTINCT InvoiceNo)                                    AS orders,
       ROUND(SUM("Line Sales") * 1.0 / COUNT(DISTINCT InvoiceNo), 2) AS avg_order_value,
       SUM(Quantity)                                                AS units
FROM Intl_Sales
WHERE "Line Type" = 'Sale';

-- Q5. Different customers on Sale lines, not counting 'No ID'.
SELECT COUNT(DISTINCT CustomerID) AS customers
FROM Intl_Sales
WHERE "Line Type" = 'Sale'
  AND CustomerID <> 'No ID';

-- Q6. Sales, orders and average order value by country (same as KPI_Country).
SELECT Country,
       Region,
       COUNT(DISTINCT InvoiceNo)                                    AS orders,
       ROUND(SUM("Line Sales"), 2)                                  AS sales,
       ROUND(SUM("Line Sales") * 1.0 / COUNT(DISTINCT InvoiceNo), 2) AS avg_order_value
FROM Intl_Sales
WHERE "Line Type" = 'Sale'
GROUP BY Country, Region
ORDER BY sales DESC;

-- Q7. The same by region (same as KPI_Region).
SELECT Region,
       COUNT(DISTINCT InvoiceNo)   AS orders,
       ROUND(SUM("Line Sales"), 2) AS sales
FROM Intl_Sales
WHERE "Line Type" = 'Sale'
GROUP BY Region
ORDER BY sales DESC;

-- Q8. The same by month (same as KPI_Month).
SELECT "Month Label",
       COUNT(DISTINCT InvoiceNo)   AS orders,
       ROUND(SUM("Line Sales"), 2) AS sales
FROM Intl_Sales
WHERE "Line Type" = 'Sale'
GROUP BY "Month Label"
ORDER BY "Month Label";

-- Q9. Cancelled value and postage/fees (IN keeps two types; ABS makes the cancellation positive).
SELECT "Line Type",
       COUNT(*)                         AS lines,
       ROUND(ABS(SUM("Line Sales")), 2) AS value
FROM Intl_Sales
WHERE "Line Type" IN ('Cancellation', 'Postage or fee')
GROUP BY "Line Type";

-- Q10. Countries with more than 50 orders (HAVING filters groups, WHERE filters rows).
SELECT Country,
       COUNT(DISTINCT InvoiceNo)   AS orders,
       ROUND(SUM("Line Sales"), 2) AS sales
FROM Intl_Sales
WHERE "Line Type" = 'Sale'
GROUP BY Country
HAVING COUNT(DISTINCT InvoiceNo) > 50
ORDER BY orders DESC;

-- Q11. Top 10 customers and their share of all international sales (subquery).
SELECT CustomerID,
       Country,
       ROUND(SUM("Line Sales"), 2) AS sales,
       ROUND(100.0 * SUM("Line Sales") /
             (SELECT SUM("Line Sales") FROM Intl_Sales WHERE "Line Type" = 'Sale'), 1) AS pct_of_sales
FROM Intl_Sales
WHERE "Line Type" = 'Sale'
  AND CustomerID <> 'No ID'
GROUP BY CustomerID, Country
ORDER BY sales DESC
LIMIT 10;

-- Q12. Data check: problems that should not exist (expect 0 in every row).
SELECT 'UK row' AS problem, COUNT(*) AS rows_found FROM Intl_Sales WHERE Country = 'United Kingdom'
UNION ALL
SELECT 'Region NOT IN MAP', COUNT(*) FROM Intl_Sales WHERE Region = 'NOT IN MAP'
UNION ALL
SELECT 'Blank Line Type', COUNT(*) FROM Intl_Sales WHERE "Line Type" IS NULL OR "Line Type" = '';

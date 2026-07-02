-- Task 3: SQL for Data Analysis

-- 1. SELECT
SELECT * FROM superstore
LIMIT 5;

-- 2. WHERE
SELECT `Order ID`, `Customer Name`, Region, Sales
FROM superstore
WHERE Region = 'West'
LIMIT 5;

-- 3. ORDER BY
SELECT `Customer Name`, Sales
FROM superstore
ORDER BY Sales DESC
LIMIT 5;

-- 4. GROUP BY
SELECT Category, SUM(Sales) AS Total_Sales
FROM superstore
GROUP BY Category
LIMIT 3;

-- 5. Aggregate Functions
SELECT
SUM(Sales) AS Total_Sales,
AVG(Sales) AS Average_Sales,
MAX(Sales) AS Highest_Sale,
MIN(Sales) AS Lowest_Sale
FROM superstore;

-- 6. Subquery
SELECT `Customer Name`, Sales
FROM superstore
WHERE Sales > (
    SELECT AVG(Sales)
    FROM superstore
)
LIMIT 5;

-- 7. Create View
CREATE VIEW west_sales AS
SELECT *
FROM superstore
WHERE Region = 'West';

-- View Output
SELECT `Customer Name`, Region, Sales
FROM west_sales
LIMIT 5;

-- 8. Create Index
CREATE INDEX idx_region
ON superstore(Region(20) );

-- Verify Index
SHOW INDEX FROM superstore;
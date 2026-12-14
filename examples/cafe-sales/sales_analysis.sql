-- Café sales: a worked portfolio example (fictional data).
-- In DB Browser, import week_1.csv as week_1 and week_2.csv as week_2.
-- Select First row contains column names and Write Changes.
-- Run each section separately and inspect the results.

-- 1. Check the imported records.
SELECT * FROM week_1 LIMIT 5;
SELECT COUNT(*) FROM week_1;
SELECT COUNT(*) FROM week_2;

-- 2. Append compatible records, retaining their provenance.
-- Rebuilding this derived table does not alter the source tables.
DROP TABLE IF EXISTS sales;
CREATE TABLE sales AS
SELECT sale_id, day_of_week, product, sale_value, 'week_1' AS source
FROM week_1
UNION ALL
SELECT sale_id, day_of_week, product, sale_value, 'week_2' AS source
FROM week_2;

-- 3. Validate the combined data.
SELECT COUNT(*) AS records, COUNT(DISTINCT sale_id) AS distinct_sales
FROM sales;

-- Look for repeated sale identifiers (expect no rows).
SELECT sale_id, COUNT(*) AS occurrences
FROM sales
GROUP BY sale_id
HAVING COUNT(*) > 1;

-- 4. Compare revenue by day of the week.
SELECT day_of_week,
       COUNT(*) AS transactions,
       ROUND(SUM(sale_value), 2) AS revenue
FROM sales
GROUP BY day_of_week
ORDER BY revenue DESC;

-- 5. Explore product sales on Saturday.
SELECT product,
       COUNT(*) AS transactions,
       ROUND(SUM(sale_value), 2) AS revenue
FROM sales
WHERE day_of_week = 'Saturday'
GROUP BY product
ORDER BY revenue DESC;

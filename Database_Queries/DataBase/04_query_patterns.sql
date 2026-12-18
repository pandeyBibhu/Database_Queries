-- USEFUL QUERY PATTERNS
-- Run 00_setup.sql first in the same SQL Server connection.

-- IN checks a value against a list. BETWEEN includes both endpoints.
SELECT product_name, category, price
FROM #products
WHERE category IN ('Stationery', 'Home')
  AND price BETWEEN 1 AND 10;

-- LIKE matches text patterns: % means any number of characters.
-- This finds product names containing the letters "book".
SELECT product_name
FROM #products
WHERE product_name LIKE '%book%';

-- IS NULL tests for a missing value. Use IS NOT NULL for a present value.
-- Do not compare NULL with = because NULL is not an ordinary value.
SELECT first_name, city
FROM #customers
WHERE city IS NULL;

-- CASE returns a value based on the first matching WHEN condition.
SELECT
    product_name,
    price,
    CASE
        WHEN price >= 20 THEN 'Expensive'
        WHEN price >= 5 THEN 'Moderate'
        ELSE 'Inexpensive'
    END AS price_group
FROM #products;

-- A subquery is a query inside another query.
-- The inner query calculates the average price; the outer query finds
-- products whose price is above that average.
SELECT product_name, price
FROM #products
WHERE price > (
    SELECT AVG(price)
    FROM #products
);

-- A common table expression (CTE) names a temporary result for one query.
-- WITH starts the CTE; the query after it uses the named result.
WITH order_totals AS (
    SELECT
        oi.order_id,
        SUM(oi.quantity * p.price) AS total
    FROM #order_items AS oi
    INNER JOIN #products AS p
        ON oi.product_id = p.product_id
    GROUP BY oi.order_id
)
SELECT order_id, ROUND(total, 2) AS order_total
FROM order_totals
WHERE total >= 10
ORDER BY total DESC;

-- UNION combines results from two SELECT statements and removes duplicates.
-- Both SELECT statements must return the same number of compatible columns.
SELECT city AS location
FROM #customers
WHERE city IS NOT NULL
UNION
SELECT category
FROM #products
ORDER BY location;

-- BASIC QUERIES
-- A query asks the database to read or change data.
-- Run 00_setup.sql first in the same SQL Server connection.

-- SELECT chooses which columns to return; FROM names the table to read.
SELECT first_name, last_name
FROM #customers;

-- * means every column. Listing columns explicitly is usually clearer.
SELECT *
FROM #products;

-- AS gives a column a temporary, readable name in the result.
SELECT product_name AS item, price AS price_in_dollars
FROM #products;

-- WHERE filters rows. Only products costing at least 10 are returned.
SELECT product_name, price
FROM #products
WHERE price >= 10;

-- AND requires both conditions; OR requires either condition.
-- Parentheses make the intended order of conditions clear.
SELECT product_name, category, price
FROM #products
WHERE (category = 'Accessories' OR category = 'Home')
  AND price < 30;

-- ORDER BY sorts the results; DESC means highest/newest first.
SELECT product_name, price
FROM #products
ORDER BY price DESC;

-- TOP (3) returns at most three rows; ORDER BY defines which three.
SELECT TOP (3) product_name, price
FROM #products
ORDER BY price DESC;

-- DISTINCT removes duplicate values from the results.
SELECT DISTINCT city
FROM #customers;

-- INSERT adds a row. Specify the column names to make the values unambiguous.
INSERT INTO #products (product_id, product_name, category, price)
VALUES (6, N'Pencil', N'Stationery', 0.75);

-- UPDATE changes rows. Always use a WHERE clause unless every row should change.
UPDATE #products
SET price = 0.80
WHERE product_id = 6;

-- DELETE removes rows. Always check the WHERE condition before deleting.
DELETE FROM #products
WHERE product_id = 6;

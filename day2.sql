-- ============================================================
--  DAY 3  |  ORDER BY, LIMIT & aliasing
--  Tables to use: customers, products, orders
-- ============================================================
 SELECT * FROM  products;
-- Q1
-- Show the 5 most expensive active products.
-- Alias the price column as "product_price".
SELECT product_name,price AS product_price FROM products 
ORDER BY  price DESC
LIMIT 5;
-- Q2
-- List all customers ordered by signup_date from oldest to newest.
-- Alias signup_date as "member_since".
 SELECT first_name,last_name,signup_date AS member_since from customers
 order by signup_date ASC;
-- Q3
-- Show the 3 customers with the highest age.
-- Exclude any customers where age is NULL.
SELECT *
from customers
WHERE age IS NOT NULL
ORDER BY age desc
LIMIT 3; 
-- Q4
-- List orders sorted by order_date newest first,
-- then by quantity from highest to lowest.
SELECT * FROM orders
order by order_date ASC , quantity DESC;
 
-- Q5
-- Get customers ranked 6th to 10th by age (youngest first).
-- Use LIMIT and OFFSET.
SELECT *
FROM customers
ORDER BY age ASC
LIMIT 5 OFFSET 5; -- offset means skipping 5 rows

-- Q6
-- Show all products sorted by category A to Z,
-- then by price from lowest to highest within each category.
-- Alias category as "product_category".
SELECT product_name,category as product_category,price
FROM products
ORDER BY category,price ASC;
 
-- ============================================================
--  DAY 1–2  |  SELECT, WHERE & filtering
--  Tables to use: customers, products, orders
-- ============================================================
 
-- Q1
-- List all customers from India.
 
-- Q2
-- Show all products in the 'Electronics' category that are currently active.
 
-- Q3
-- Find all orders with a status of 'Cancelled' or 'Refunded'.
 
-- Q4
-- Show customers whose age is between 25 and 35 (inclusive).
 
-- Q5
-- Find products priced below $30.
 
-- Q6
-- List all customers where the loyalty_tier is NULL (missing).
 
-- Q7
-- Find customers whose first name starts with the letter 'A'.
 
-- Q8
-- Show all orders where a discount was applied (discount_pct greater than 0).
 
-- Q9
-- List female customers who are NOT from India, Germany, or Japan.
 
-- Q10
-- Find products that are inactive (is_active = false).
 
 
 
SELECT * from customers
where country = 'India';



SELECT * from products
where category = 'Electronics' and is_active = TRUE;

SELECT * from orders
where status = 'Cancelled' or status = 'Refunded';

SELECT * from customers
where age BETWEEN 25 and 35;

SELECT * FROM products
where price < 30;

SELECT * FROM customers
where loyalty_tier IS NULL;

SELECT * FROM customers
WHERE
    first_name LIKE 'A%';

SELECT * FROM orders
where discount_pct > 0;

SELECT * FROM customers
WHERE gender = 'Female'
and country NOT IN ('India','Germany','Japan');

SELECT * FROM products
where is_active = FALSE;
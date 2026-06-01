-- ============================================================
--  DAY 4  |  Aggregate functions & GROUP BY
--  Tables to use: customers, products, orders
-- ============================================================
 
-- Q1
-- How many customers are there in each loyalty_tier?
SELECT COUNT(customer_id) ,loyalty_tier from customers
where loyalty_tier is NOT NULL
    GROUP BY loyalty_tier;
 
-- Q2
-- What is the average product price per category?
-- Round to 2 decimal places.
SELECT category,ROUND((AVG(price)),2) from products
GROUP BY category;
 
-- Q3
-- How many orders exist for each order status?
-- Sort by count descending.
SELECT status,COUNT(order_id) FROM orders
group by status;

-- Q4
-- What is the total quantity of items ordered per product_id?
SELECT product_id, SUM(quantity) AS total_ordered
FROM orders
GROUP BY product_id
ORDER BY total_ordered DESC;
-- Q5
-- What is the maximum and minimum price in each product category?
 SELECT category,MAX(price),MIN(price) from products
 GROUP by category;
-- Q6
-- How many customers signed up each year?
-- Hint: use EXTRACT(YEAR FROM signup_date).
 SELECT EXTRACT(YEAR FROM signup_date) AS sign_up,COUNT(customer_id) from customers
 GROUP BY sign_up;

-- Q7
-- Find categories where the average product price is above $50.
-- Use HAVING.
SELECT category,AVG(price) from products
GROUP BY category
HAVING AVG(price) > 50;
 
-- Q8
-- How many distinct countries do customers come from?
SELECT DISTINCT(country) from customers;
 
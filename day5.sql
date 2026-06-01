

SELECT * FROM customers LIMIT 2;
SELECT * FROM orders LIMIT 2;
SELECT * FROM products LIMIT 2;

--  DAY 5–6  |  JOINs
--  Tables to use: customers, products, orders, employees, departments
-- ============================================================
 
-- Q1
-- Show each order with the customer's full name and the product name.
-- (INNER JOIN orders → customers → products)
 SELECT o.order_id,CONCAT(c.first_name,' ',c.last_name) as Full_Name , p.product_name  from orders o 
  INNER JOIN customers c 
    on o.customer_id = c.customer_id
    INNER JOIN products p ON
    p.product_id = o.product_id;
-- Q2
-- Find customers who have never placed any order.
-- (LEFT JOIN + IS NULL)
 
-- Q3
-- Show all products and the total number of times each was ordered.
-- Include products that have never been ordered (show 0).
-- (LEFT JOIN products → orders)
 
-- Q4
-- List all completed orders showing:
-- customer full name, product name, quantity, unit_price, and discount_pct.
 
-- Q5
-- Show each employee's full name, job title,
-- and the name of their department.
-- (JOIN employees → departments)
 
-- Q6
-- Show each employee with their manager's name.
-- Employees with no manager (the CEO) should still appear.
-- (Self-join on employees)
 
-- Q7
-- Find all orders placed by Gold or Platinum customers.
-- Show customer name, loyalty_tier, product name, and order status.
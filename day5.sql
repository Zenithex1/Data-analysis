SELECT
    *
FROM
    customers
LIMIT
    2;

SELECT
    *
FROM
    orders
LIMIT
    2;

SELECT
    *
FROM
    products
LIMIT
    2;

--  DAY 5–6  |  JOINs
--  Tables to use: customers, products, orders, employees, departments
-- ============================================================
-- Q1
-- Show each order with the customer's full name and the product name.
-- (INNER JOIN orders → customers → products)
SELECT
    o.order_id,
    CONCAT (c.first_name, ' ', c.last_name) as Full_Name,
    p.product_name
from
    orders o
    INNER JOIN customers c on o.customer_id = c.customer_id
    INNER JOIN products p ON p.product_id = o.product_id;

-- Q2
-- Find customers who have never placed any order.
-- (LEFT JOIN + IS NULL)
SELECT
    c.customer_id,
    o.order_id
from
    customers c
    LEFT JOIN orders o on c.customer_id = o.customer_id
WHERE
    o.order_id IS NULL;

-- Q3
-- Show all products and the total number of times each was ordered.
-- Include products that have never been ordered (show 0).
-- (LEFT JOIN products → orders)
SELECT
    p.product_name,
    COUNT(o.order_id) as times_ordered
FROM
    products p
    LEFT JOIN orders o on p.product_id = o.product_id
GROUP BY
    p.product_id
ORDER BY
    times_ordered;

-- Q4
-- List all completed orders showing:
-- customer full name, product name, quantity, unit_price, and discount_pct.
SELECT
    CONCAT (c.first_name, ' ', c.last_name),
    p.product_name,
    o.quantity,
    o.unit_price,
    o.discount_pct
FROM
    customers c
    INNER JOIN orders o on c.customer_id = o.customer_id
    inner JOIN products p on o.product_id = p.product_id
where
    o.status = 'Completed';

-- Show each employee's full name, job title,
-- and the name of their department.
-- (JOIN employees → departments)
SELECT
    e.full_Name,
    e.job_title,
    d.dept_name
from
    employees e
    JOIN departments d ON e.dept_id = d.dept_id;

-- Q6
-- Show each employee with their manager's name.
-- Employees with no manager (the CEO) should still appear.
-- (Self-join on employees)
SELECT
    e.employee_id,
    e.full_name AS employee_name,
    em.full_name AS manager_name,
    em.job_title
FROM
    employees e
    LEFT JOIN employees em ON e.manager_id = em.employee_id;

-- Q7
-- Find all orders placed by Gold or Platinum customers.
-- Show customer name, loyalty_tier, product name, and order status.
SELECT
    c.first_name,
    c.loyalty_tier,
    p.product_name,
    o.status
from
    orders o
    JOIN products p on o.product_id = p.product_id
    JOIN customers c on o.customer_id = c.customer_id
WHERE
    loyalty_tier IN ('Gold', 'Platinum');

--Test
SELECT
    *
FROM
    employees;

SELECT
    *
FROM
    departments;
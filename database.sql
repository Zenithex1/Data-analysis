DROP TABLE IF EXISTS orders      CASCADE;
DROP TABLE IF EXISTS customers   CASCADE;
DROP TABLE IF EXISTS products    CASCADE;
DROP TABLE IF EXISTS employees   CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
 
CREATE TABLE customers (
    customer_id   SERIAL PRIMARY KEY,
    first_name    TEXT,
    last_name     TEXT,
    email         TEXT,
    city          TEXT,
    country       TEXT,
    age           INT,
    gender        TEXT,
    signup_date   DATE,
    loyalty_tier  TEXT
);
 
INSERT INTO customers
  (first_name, last_name, email, city, country, age, gender, signup_date, loyalty_tier)
VALUES
  ('Aarav',    'Sharma',      'aarav.sharma@mail.com',   'Kathmandu',  'Nepal',        28, 'Male',   '2021-03-15', 'Gold'),
  ('Priya',    'Patel',       'priya.patel@mail.com',    'Mumbai',     'India',        34, 'Female', '2020-07-22', 'Platinum'),
  ('Carlos',   'Rivera',      'carlos.r@mail.com',       'Lima',       'Peru',         45, 'Male',   '2019-11-01', 'Silver'),
  ('Amina',    'Hassan',      'amina.h@mail.com',        'Nairobi',    'Kenya',        29, 'Female', '2022-01-10', 'Bronze'),
  ('Lena',     'Müller',      'lena.m@mail.com',         'Berlin',     'Germany',      38, 'Female', '2021-06-05', 'Gold'),
  ('James',    'Okafor',      'james.o@mail.com',        'Lagos',      'Nigeria',      52, 'Male',   '2018-09-30', 'Platinum'),
  ('Yuki',     'Tanaka',      'yuki.t@mail.com',         'Tokyo',      'Japan',        24, 'Female', '2023-02-14', 'Bronze'),
  ('Mohammed', 'Al-Rashid',   'mo.alr@mail.com',         'Dubai',      'UAE',          41, 'Male',   '2020-04-18', 'Silver'),
  ('Sofia',    'Costa',       'sofia.c@mail.com',        'Lisbon',     'Portugal',     33, 'Female', '2021-12-01', 'Gold'),
  ('David',    'Kim',         'david.k@mail.com',        'Seoul',      'South Korea',  27, 'Male',   '2022-08-09', 'Bronze'),
  ('Fatima',   'Zahra',       'fatima.z@mail.com',       'Casablanca', 'Morocco',      36, 'Female', '2020-03-25', 'Silver'),
  ('Lucas',    'Oliveira',    'lucas.o@mail.com',        'São Paulo',  'Brazil',       30, 'Male',   '2021-10-17', 'Gold'),
  ('Nadia',    'Petrov',      'nadia.p@mail.com',        'Moscow',     'Russia',       44, 'Female', '2019-05-08', 'Platinum'),
  ('Kwame',    'Asante',      'kwame.a@mail.com',        'Accra',      'Ghana',        31, 'Male',   '2022-07-03', 'Bronze'),
  ('Isabella', 'Rossi',       'isabella.r@mail.com',     'Milan',      'Italy',        26, 'Female', '2023-01-20', 'Silver'),
  ('Omar',     'Farouq',      'omar.f@mail.com',         'Cairo',      'Egypt',        48, 'Male',   '2018-12-11', 'Platinum'),
  ('Mei',      'Lin',         'mei.lin@mail.com',        'Shanghai',   'China',        22, 'Female', '2023-05-30', 'Bronze'),
  ('Arjun',    'Nair',        'arjun.n@mail.com',        'Bangalore',  'India',        35, 'Male',   '2020-09-14', 'Gold'),
  ('Elena',    'Popescu',     'elena.pop@mail.com',      'Bucharest',  'Romania',      29, 'Female', '2022-04-06', 'Silver'),
  ('Samuel',   'Mensah',      'samuel.m@mail.com',       'Kumasi',     'Ghana',        40, 'Male',   '2019-08-22', 'Gold'),
  ('Hana',     'Kovač',       'hana.k@mail.com',         'Zagreb',     'Croatia',    NULL, 'Female', '2022-11-15', 'Bronze'),
  ('Ravi',     'Gupta',       'ravi.g@mail.com',         'Delhi',      'India',        55, 'Male',   '2017-06-01', 'Platinum'),
  ('Zara',     'Ahmed',       'zara.a@mail.com',         'Karachi',    'Pakistan',     23, 'Female', '2023-03-08', NULL),
  ('Felix',    'Wagner',      'felix.w@mail.com',        'Hamburg',    'Germany',      37, 'Male',   '2021-01-25', 'Silver'),
  ('Ayasha',   'Running Bear','ayasha.rb@mail.com',      'Toronto',    'Canada',       32, 'Female', '2022-06-19', 'Gold');
 
 
CREATE TABLE products (
    product_id    SERIAL PRIMARY KEY,
    product_name  TEXT,
    category      TEXT,
    price         NUMERIC(8,2),
    stock_qty     INT,
    supplier      TEXT,
    is_active     BOOLEAN
);
 
INSERT INTO products
  (product_name, category, price, stock_qty, supplier, is_active)
VALUES
  ('Wireless Mouse',             'Electronics', 29.99, 150, 'TechSource',  TRUE),
  ('Mechanical Keyboard',        'Electronics', 89.99,  80, 'TechSource',  TRUE),
  ('USB-C Hub',                  'Electronics', 45.00, 200, 'ConnectPro',  TRUE),
  ('Laptop Stand',               'Accessories', 35.50, 120, 'ErgoWorld',   TRUE),
  ('Noise-Cancelling Headphones','Electronics',149.99,  60, 'SoundMax',    TRUE),
  ('Webcam HD',                  'Electronics', 59.99, 100, 'TechSource',  TRUE),
  ('Desk Lamp LED',              'Accessories', 24.99, 300, 'LightCo',     TRUE),
  ('Ergonomic Chair',            'Furniture',  299.00,  40, 'ErgoWorld',   TRUE),
  ('Standing Desk',              'Furniture',  499.00,  25, 'ErgoWorld',   TRUE),
  ('Monitor 27 inch',            'Electronics',379.00,  55, 'VisualTech',  TRUE),
  ('Notebook A5',                'Stationery',   4.99, 500, 'PaperPlus',   TRUE),
  ('Ballpoint Pens (10pk)',      'Stationery',   6.50, 400, 'PaperPlus',   TRUE),
  ('Whiteboard Markers',         'Stationery',   8.99, 250, 'PaperPlus',   TRUE),
  ('Cable Management Kit',       'Accessories', 14.99, 180, 'ConnectPro',  TRUE),
  ('Mousepad XL',                'Accessories', 19.99, 220, 'TechSource',  TRUE),
  ('Portable SSD 1TB',           'Electronics',109.99,  70, 'StorageKing', TRUE),
  ('Screen Cleaner Kit',         'Accessories',  9.99, 350, 'LightCo',     TRUE),
  ('Smart Power Strip',          'Electronics', 39.99, 130, 'ConnectPro',  TRUE),
  ('Laptop Backpack',            'Accessories', 65.00,  90, 'TravelPro',   TRUE),
  ('Office Plant (Succulent)',   'Decor',        12.00, 200, 'GreenSpace',  TRUE),
  ('Vintage Desk Clock',         'Decor',        34.99,  60, 'GreenSpace',  FALSE),
  ('Foldable Monitor Arm',       'Accessories', 79.00,  45, 'ErgoWorld',   TRUE),
  ('Wireless Charger',           'Electronics', 29.00, 160, 'TechSource',  TRUE),
  ('Blue Light Glasses',         'Accessories', 22.50, 110, 'ErgoWorld',   TRUE),
  ('Thermal Coffee Mug',         'Accessories', 18.00, 275, 'TravelPro',   FALSE);
 
 
CREATE TABLE orders (
    order_id      SERIAL PRIMARY KEY,
    customer_id   INT REFERENCES customers(customer_id),
    product_id    INT REFERENCES products(product_id),
    order_date    DATE,
    quantity      INT,
    unit_price    NUMERIC(8,2),
    discount_pct  NUMERIC(4,2),
    status        TEXT
);
 
INSERT INTO orders
  (customer_id, product_id, order_date, quantity, unit_price, discount_pct, status)
VALUES
  (1,  1,  '2024-01-05', 2,  29.99,  0.00, 'Completed'),
  (1,  5,  '2024-01-20', 1, 149.99, 10.00, 'Completed'),
  (2,  10, '2024-01-07', 1, 379.00,  5.00, 'Completed'),
  (2,  8,  '2024-02-14', 2, 299.00,  0.00, 'Completed'),
  (3,  3,  '2024-01-12', 3,  45.00,  0.00, 'Completed'),
  (3,  16, '2024-03-01', 1, 109.99, 15.00, 'Completed'),
  (4,  11, '2024-02-03', 5,   4.99,  0.00, 'Completed'),
  (4,  12, '2024-02-03', 3,   6.50,  0.00, 'Completed'),
  (5,  2,  '2024-01-18', 1,  89.99,  0.00, 'Completed'),
  (5,  4,  '2024-02-22', 1,  35.50, 10.00, 'Completed'),
  (6,  9,  '2024-01-25', 1, 499.00, 20.00, 'Completed'),
  (6,  8,  '2024-03-10', 2, 299.00,  5.00, 'Completed'),
  (7,  23, '2024-02-08', 2,  29.00,  0.00, 'Completed'),
  (7,  17, '2024-02-08', 1,   9.99,  0.00, 'Completed'),
  (8,  10, '2024-01-30', 1, 379.00, 10.00, 'Completed'),
  (8,  22, '2024-03-15', 1,  79.00,  0.00, 'Pending'),
  (9,  6,  '2024-02-11', 1,  59.99,  0.00, 'Completed'),
  (9,  19, '2024-03-05', 1,  65.00,  5.00, 'Completed'),
  (10, 1,  '2024-01-09', 1,  29.99,  0.00, 'Completed'),
  (10, 15, '2024-02-28', 2,  19.99,  0.00, 'Completed'),
  (11, 5,  '2024-01-14', 1, 149.99,  0.00, 'Refunded'),
  (11, 24, '2024-03-20', 1,  22.50,  0.00, 'Completed'),
  (12, 18, '2024-02-01', 2,  39.99,  0.00, 'Completed'),
  (12, 7,  '2024-02-01', 3,  24.99,  0.00, 'Completed'),
  (13, 9,  '2024-01-03', 1, 499.00, 15.00, 'Completed'),
  (13, 10, '2024-03-22', 2, 379.00,  0.00, 'Pending'),
  (14, 20, '2024-02-17', 4,  12.00,  0.00, 'Completed'),
  (14, 11, '2024-02-17',10,   4.99,  0.00, 'Completed'),
  (15, 2,  '2024-01-23', 1,  89.99, 10.00, 'Completed'),
  (15, 4,  '2024-03-12', 1,  35.50,  0.00, 'Cancelled'),
  (16, 8,  '2024-01-06', 1, 299.00,  0.00, 'Completed'),
  (16, 9,  '2024-02-25', 1, 499.00, 10.00, 'Completed'),
  (17, 23, '2024-03-18', 1,  29.00,  0.00, 'Completed'),
  (17, 14, '2024-03-18', 2,  14.99,  0.00, 'Completed'),
  (18, 6,  '2024-02-06', 1,  59.99,  5.00, 'Completed'),
  (18, 1,  '2024-03-25', 3,  29.99,  0.00, 'Pending'),
  (19, 16, '2024-01-16', 1, 109.99,  0.00, 'Completed'),
  (19, 3,  '2024-02-20', 2,  45.00,  0.00, 'Completed'),
  (20, 10, '2024-01-28', 1, 379.00,  5.00, 'Completed'),
  (20, 5,  '2024-03-08', 1, 149.99,  0.00, 'Completed'),
  (21, 7,  '2024-02-13', 2,  24.99,  0.00, 'Completed'),
  (22, 9,  '2024-01-02', 1, 499.00,  0.00, 'Completed'),
  (22, 2,  '2024-03-28', 1,  89.99, 20.00, 'Pending'),
  (23, 1,  '2024-02-09', 4,  29.99,  0.00, 'Completed'),
  (24, 18, '2024-01-19', 1,  39.99,  0.00, 'Completed'),
  (25, 19, '2024-03-02', 1,  65.00,  0.00, 'Completed'),
  (1,  15, '2024-03-14', 1,  19.99,  0.00, 'Completed'),
  (3,  7,  '2024-03-29', 2,  24.99,  0.00, 'Pending'),
  (6,  16, '2024-02-19', 1, 109.99, 10.00, 'Completed'),
  (8,  5,  '2024-01-11', 1, 149.99,  0.00, 'Cancelled');
 
 
CREATE TABLE departments (
    dept_id    SERIAL PRIMARY KEY,
    dept_name  TEXT,
    location   TEXT
);
 
INSERT INTO departments (dept_name, location) VALUES
  ('Engineering',      'Floor 3'),
  ('Marketing',        'Floor 2'),
  ('Sales',            'Floor 1'),
  ('HR',               'Floor 2'),
  ('Data & Analytics', 'Floor 3');
 
CREATE TABLE employees (
    employee_id   SERIAL PRIMARY KEY,
    full_name     TEXT,
    job_title     TEXT,
    dept_id       INT REFERENCES departments(dept_id),
    manager_id    INT REFERENCES employees(employee_id),
    salary        NUMERIC(10,2),
    hire_date     DATE,
    is_active     BOOLEAN
);
 
INSERT INTO employees
  (full_name, job_title, dept_id, manager_id, salary, hire_date, is_active)
VALUES
  ('Rachel Green',     'CEO',                 NULL, NULL,  180000, '2015-01-01', TRUE),
  ('Ross Geller',      'VP Engineering',      1,    1,     130000, '2016-03-15', TRUE),
  ('Monica Bing',      'VP Marketing',        2,    1,     125000, '2016-06-01', TRUE),
  ('Chandler Bing',    'VP Sales',            3,    1,     120000, '2017-02-20', TRUE),
  ('Joey Tribbiani',   'Head of HR',          4,    1,     110000, '2017-09-10', TRUE),
  ('Phoebe Buffay',    'Head of Data',        5,    1,     128000, '2018-01-15', TRUE),
  ('Gunther Central',  'Senior Engineer',     1,    2,      95000, '2018-05-01', TRUE),
  ('Janice Hosenstein','Marketing Manager',   2,    3,      88000, '2019-03-22', TRUE),
  ('Mike Hannigan',    'Sales Manager',       3,    4,      85000, '2019-07-11', TRUE),
  ('Emily Waltham',    'Data Analyst',        5,    6,      72000, '2020-01-08', TRUE),
  ('Richard Burke',    'Data Analyst',        5,    6,      74000, '2020-04-01', TRUE),
  ('Pete Becker',      'Engineer',            1,    7,      82000, '2020-08-15', TRUE),
  ('Tag Jones',        'Sales Rep',           3,    9,      62000, '2021-02-01', TRUE),
  ('Paul Stevens',     'HR Specialist',       4,    5,      58000, '2021-06-14', TRUE),
  ('Danny Arora',      'Marketing Analyst',   2,    8,      67000, '2021-11-01', TRUE),
  ('Mona Gardner',     'Engineer',            1,    7,      80000, '2022-03-07', TRUE),
  ('Frank Buffay',     'Data Analyst',        5,    6,      70000, '2022-07-20', TRUE),
  ('Sandra Green',     'Sales Rep',           3,    9,      60000, '2022-09-05', TRUE),
  ('Alice Knight',     'HR Specialist',       4,    5,      57000, '2023-01-17', TRUE),
  ('Bob Morse',        'Engineer',            1,    2,      78000, '2023-04-03', FALSE);


SELECT * from orders;

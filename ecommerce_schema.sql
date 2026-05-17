-- ============================================================
--  E-COMMERCE SALES ANALYTICS PROJECT
--  Created for: Data Analyst Portfolio
--  Database: MySQL 8.0+
-- ============================================================

-- STEP 1: Create and use the database
CREATE DATABASE IF NOT EXISTS ecommerce_analytics;
USE ecommerce_analytics;

-- ============================================================
-- TABLE 1: customers
-- Stores information about every registered customer
-- ============================================================
CREATE TABLE IF NOT EXISTS customers (
    customer_id   INT AUTO_INCREMENT PRIMARY KEY,
    full_name     VARCHAR(100)  NOT NULL,
    email         VARCHAR(150)  NOT NULL UNIQUE,
    gender        ENUM('Male','Female','Other') NOT NULL,
    age           INT           NOT NULL,
    city          VARCHAR(100)  NOT NULL,
    state         VARCHAR(100)  NOT NULL,
    signup_date   DATE          NOT NULL
);

-- ============================================================
-- TABLE 2: products
-- Catalog of all products sold on the platform
-- ============================================================
CREATE TABLE IF NOT EXISTS products (
    product_id    INT AUTO_INCREMENT PRIMARY KEY,
    product_name  VARCHAR(200)  NOT NULL,
    category      VARCHAR(100)  NOT NULL,
    sub_category  VARCHAR(100)  NOT NULL,
    cost_price    DECIMAL(10,2) NOT NULL,   -- what we paid
    sell_price    DECIMAL(10,2) NOT NULL    -- what customer pays
);

-- ============================================================
-- TABLE 3: orders
-- Every order placed on the platform
-- ============================================================
CREATE TABLE IF NOT EXISTS orders (
    order_id      INT AUTO_INCREMENT PRIMARY KEY,
    customer_id   INT           NOT NULL,
    order_date    DATE          NOT NULL,
    status        ENUM('Delivered','Returned','Cancelled','Pending') NOT NULL,
    payment_mode  ENUM('Credit Card','Debit Card','UPI','Net Banking','COD') NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

-- ============================================================
-- TABLE 4: order_items
-- Line-items inside each order (one order can have many items)
-- ============================================================
CREATE TABLE IF NOT EXISTS order_items (
    item_id       INT AUTO_INCREMENT PRIMARY KEY,
    order_id      INT           NOT NULL,
    product_id    INT           NOT NULL,
    quantity      INT           NOT NULL,
    unit_price    DECIMAL(10,2) NOT NULL,
    discount_pct  DECIMAL(5,2)  DEFAULT 0.00,  -- e.g. 10.00 means 10% off
    FOREIGN KEY (order_id)   REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

-- ============================================================
-- SAMPLE DATA INSERTS
-- (In real life this comes from your production DB export or CSV)
-- ============================================================

-- Customers (20 sample rows)
INSERT INTO customers (full_name, email, gender, age, city, state, signup_date) VALUES
('Aarav Sharma',     'aarav.sharma@gmail.com',    'Male',   28, 'Mumbai',     'Maharashtra',  '2022-01-15'),
('Priya Mehta',      'priya.mehta@gmail.com',     'Female', 34, 'Delhi',      'Delhi',        '2022-02-20'),
('Rohan Gupta',      'rohan.gupta@yahoo.com',     'Male',   22, 'Bangalore',  'Karnataka',    '2022-03-05'),
('Sneha Patel',      'sneha.patel@gmail.com',     'Female', 29, 'Ahmedabad',  'Gujarat',      '2022-04-12'),
('Karan Singh',      'karan.singh@outlook.com',   'Male',   45, 'Chandigarh', 'Punjab',       '2022-05-01'),
('Anjali Rao',       'anjali.rao@gmail.com',      'Female', 31, 'Hyderabad',  'Telangana',    '2022-06-18'),
('Vikram Nair',      'vikram.nair@gmail.com',     'Male',   27, 'Chennai',    'Tamil Nadu',   '2022-07-22'),
('Neha Joshi',       'neha.joshi@gmail.com',      'Female', 26, 'Pune',       'Maharashtra',  '2022-08-09'),
('Arjun Khanna',     'arjun.khanna@gmail.com',    'Male',   38, 'Kolkata',    'West Bengal',  '2022-09-14'),
('Pooja Verma',      'pooja.verma@gmail.com',     'Female', 33, 'Jaipur',     'Rajasthan',    '2022-10-30'),
('Rahul Das',        'rahul.das@gmail.com',       'Male',   24, 'Guwahati',   'Assam',        '2022-11-11'),
('Kavya Reddy',      'kavya.reddy@gmail.com',     'Female', 30, 'Hyderabad',  'Telangana',    '2022-12-05'),
('Siddharth Iyer',   'sid.iyer@gmail.com',        'Male',   41, 'Mumbai',     'Maharashtra',  '2023-01-08'),
('Meera Pillai',     'meera.pillai@gmail.com',    'Female', 36, 'Kochi',      'Kerala',       '2023-02-14'),
('Aditya Tiwari',    'aditya.tiwari@gmail.com',   'Male',   23, 'Lucknow',    'Uttar Pradesh','2023-03-20'),
('Riya Bose',        'riya.bose@gmail.com',       'Female', 28, 'Kolkata',    'West Bengal',  '2023-04-25'),
('Manish Chaudhary', 'manish.chaudhary@gmail.com','Male',   47, 'Patna',      'Bihar',        '2023-05-30'),
('Tanvi Shah',       'tanvi.shah@gmail.com',      'Female', 25, 'Surat',      'Gujarat',      '2023-06-15'),
('Nikhil Kumar',     'nikhil.kumar@gmail.com',    'Male',   32, 'Delhi',      'Delhi',        '2023-07-03'),
('Divya Mishra',     'divya.mishra@gmail.com',    'Female', 29, 'Varanasi',   'Uttar Pradesh','2023-08-19');

-- Products (15 sample rows across categories)
INSERT INTO products (product_name, category, sub_category, cost_price, sell_price) VALUES
('Samsung Galaxy S23',          'Electronics',  'Smartphones',    45000, 72000),
('Apple iPhone 14',             'Electronics',  'Smartphones',    65000,105000),
('Sony WH-1000XM5 Headphones',  'Electronics',  'Audio',           18000, 29999),
('Dell Inspiron 15 Laptop',     'Electronics',  'Laptops',         45000, 65000),
('Nike Air Max 270',            'Fashion',      'Footwear',         4500,  9999),
('Levi\'s 511 Slim Jeans',      'Fashion',      'Clothing',         1800,  4999),
('Prestige Induction Cooktop',  'Home & Kitchen','Kitchen Appliances',2200, 4500),
('Philips Air Fryer',           'Home & Kitchen','Kitchen Appliances',4500, 8999),
('IKEA KALLAX Shelf Unit',      'Furniture',    'Storage',          6000,  9500),
('Wildcraft Hiking Backpack',   'Sports',       'Bags',             1200,  2999),
('Yoga Mat Premium 6mm',        'Sports',       'Fitness',           400,  1299),
('Kindle Paperwhite',           'Electronics',  'E-Readers',        8000, 13999),
('Boat Airdopes 141',           'Electronics',  'Audio',             700,  1999),
('Lakme Face Serum 30ml',       'Beauty',       'Skincare',          350,   999),
('The Alchemist (Book)',        'Books',        'Fiction',           150,   399);

-- Orders (30 sample rows spread across 2022-2023)
INSERT INTO orders (customer_id, order_date, status, payment_mode) VALUES
(1,  '2022-01-20', 'Delivered',  'Credit Card'),
(2,  '2022-02-25', 'Delivered',  'UPI'),
(3,  '2022-03-10', 'Returned',   'Debit Card'),
(4,  '2022-04-15', 'Delivered',  'COD'),
(5,  '2022-05-05', 'Delivered',  'Net Banking'),
(6,  '2022-06-20', 'Cancelled',  'Credit Card'),
(7,  '2022-07-25', 'Delivered',  'UPI'),
(8,  '2022-08-12', 'Delivered',  'Credit Card'),
(9,  '2022-09-18', 'Delivered',  'COD'),
(10, '2022-10-31', 'Returned',   'Debit Card'),
(11, '2022-11-15', 'Delivered',  'UPI'),
(12, '2022-12-10', 'Delivered',  'Credit Card'),
(13, '2023-01-12', 'Delivered',  'Net Banking'),
(14, '2023-02-18', 'Delivered',  'UPI'),
(15, '2023-03-22', 'Cancelled',  'COD'),
(16, '2023-04-28', 'Delivered',  'Credit Card'),
(17, '2023-05-31', 'Delivered',  'UPI'),
(18, '2023-06-17', 'Delivered',  'Debit Card'),
(19, '2023-07-06', 'Returned',   'Credit Card'),
(20, '2023-08-22', 'Delivered',  'COD'),
(1,  '2023-09-05', 'Delivered',  'UPI'),
(2,  '2023-09-15', 'Delivered',  'Credit Card'),
(3,  '2023-10-01', 'Delivered',  'Net Banking'),
(5,  '2023-10-20', 'Delivered',  'UPI'),
(8,  '2023-11-01', 'Delivered',  'Credit Card'),
(10, '2023-11-15', 'Delivered',  'COD'),
(12, '2023-12-05', 'Delivered',  'UPI'),
(14, '2023-12-10', 'Cancelled',  'Debit Card'),
(6,  '2023-12-20', 'Delivered',  'Credit Card'),
(9,  '2023-12-28', 'Delivered',  'UPI');

-- Order Items (multiple items per order)
INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_pct) VALUES
(1,  1, 1, 72000, 5.00),
(1,  13,1,  1999, 0.00),
(2,  5, 2,  9999,10.00),
(3,  4, 1, 65000, 0.00),
(4,  7, 1,  4500, 0.00),
(4,  11,2,  1299, 5.00),
(5,  2, 1,105000,10.00),
(6,  8, 1,  8999, 0.00),
(7,  3, 1, 29999, 8.00),
(7,  14,3,   999, 0.00),
(8,  6, 2,  4999, 5.00),
(9,  9, 1,  9500, 0.00),
(9,  10,1,  2999,10.00),
(10, 12,1, 13999, 0.00),
(11, 1, 1, 72000,15.00),
(12, 5, 1,  9999, 0.00),
(12, 15,3,   399, 0.00),
(13, 4, 1, 65000, 5.00),
(14, 8, 1,  8999,10.00),
(15, 6, 1,  4999, 0.00),
(16, 2, 1,105000, 8.00),
(17, 3, 1, 29999, 0.00),
(18, 7, 2,  4500, 5.00),
(18, 11,1,  1299, 0.00),
(19, 13,2,  1999, 0.00),
(20, 10,2,  2999, 5.00),
(21, 12,1, 13999,10.00),
(22, 9, 1,  9500, 0.00),
(23, 14,2,   999, 0.00),
(23, 15,5,   399, 0.00),
(24, 1, 1, 72000, 5.00),
(25, 5, 3,  9999,10.00),
(26, 6, 2,  4999, 0.00),
(27, 2, 1,105000,12.00),
(28, 8, 1,  8999, 0.00),
(29, 3, 1, 29999, 5.00),
(30, 4, 1, 65000, 0.00);


-- ============================================================
-- ANALYSIS QUERIES (Run these one by one to understand the data)
-- ============================================================

-- -------------------------------------------------------
-- QUERY 1: Total Revenue, Total Cost, Total Profit
-- Business Question: How much money did we make overall?
-- -------------------------------------------------------
SELECT
    SUM(oi.quantity * oi.unit_price * (1 - oi.discount_pct/100))  AS total_revenue,
    SUM(oi.quantity * p.cost_price)                                AS total_cost,
    SUM(oi.quantity * oi.unit_price * (1 - oi.discount_pct/100))
      - SUM(oi.quantity * p.cost_price)                            AS total_profit,
    ROUND(
      (SUM(oi.quantity * oi.unit_price * (1 - oi.discount_pct/100))
       - SUM(oi.quantity * p.cost_price))
      / SUM(oi.quantity * oi.unit_price * (1 - oi.discount_pct/100)) * 100
    , 2)                                                           AS profit_margin_pct
FROM order_items oi
JOIN orders      o  ON oi.order_id   = o.order_id
JOIN products    p  ON oi.product_id = p.product_id
WHERE o.status = 'Delivered';

-- -------------------------------------------------------
-- QUERY 2: Monthly Revenue Trend
-- Business Question: Which months are our best/worst?
-- -------------------------------------------------------
SELECT
    DATE_FORMAT(o.order_date, '%Y-%m')                            AS month,
    COUNT(DISTINCT o.order_id)                                    AS total_orders,
    SUM(oi.quantity * oi.unit_price * (1 - oi.discount_pct/100)) AS revenue
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
WHERE o.status = 'Delivered'
GROUP BY month
ORDER BY month;

-- -------------------------------------------------------
-- QUERY 3: Revenue & Profit by Category
-- Business Question: Which product category earns the most?
-- -------------------------------------------------------
SELECT
    p.category,
    SUM(oi.quantity)                                               AS units_sold,
    ROUND(SUM(oi.quantity * oi.unit_price * (1 - oi.discount_pct/100)), 2) AS revenue,
    ROUND(SUM(oi.quantity * p.cost_price), 2)                     AS cost,
    ROUND(SUM(oi.quantity * oi.unit_price * (1 - oi.discount_pct/100))
          - SUM(oi.quantity * p.cost_price), 2)                   AS profit,
    ROUND((SUM(oi.quantity * oi.unit_price * (1 - oi.discount_pct/100))
           - SUM(oi.quantity * p.cost_price))
          / SUM(oi.quantity * oi.unit_price * (1 - oi.discount_pct/100)) * 100, 2) AS margin_pct
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
JOIN orders   o ON oi.order_id   = o.order_id
WHERE o.status = 'Delivered'
GROUP BY p.category
ORDER BY revenue DESC;

-- -------------------------------------------------------
-- QUERY 4: Top 5 Best-Selling Products
-- Business Question: Which products drive the most sales?
-- -------------------------------------------------------
SELECT
    p.product_name,
    p.category,
    SUM(oi.quantity)                                               AS total_units_sold,
    ROUND(SUM(oi.quantity * oi.unit_price * (1 - oi.discount_pct/100)), 2) AS total_revenue
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
JOIN orders   o ON oi.order_id   = o.order_id
WHERE o.status = 'Delivered'
GROUP BY p.product_id, p.product_name, p.category
ORDER BY total_revenue DESC
LIMIT 5;

-- -------------------------------------------------------
-- QUERY 5: Revenue by State (Geographic Analysis)
-- Business Question: Which states bring us the most money?
-- -------------------------------------------------------
SELECT
    c.state,
    COUNT(DISTINCT o.order_id)                                    AS total_orders,
    ROUND(SUM(oi.quantity * oi.unit_price * (1 - oi.discount_pct/100)), 2) AS revenue
FROM orders   o
JOIN customers  c  ON o.customer_id  = c.customer_id
JOIN order_items oi ON o.order_id   = oi.order_id
WHERE o.status = 'Delivered'
GROUP BY c.state
ORDER BY revenue DESC;

-- -------------------------------------------------------
-- QUERY 6: Payment Method Preference
-- Business Question: How do our customers prefer to pay?
-- -------------------------------------------------------
SELECT
    payment_mode,
    COUNT(*) AS total_orders,
    ROUND(COUNT(*) / (SELECT COUNT(*) FROM orders) * 100, 1) AS percentage
FROM orders
GROUP BY payment_mode
ORDER BY total_orders DESC;

-- -------------------------------------------------------
-- QUERY 7: Order Status Summary (Return & Cancellation Rate)
-- Business Question: How many orders are returned or cancelled?
-- -------------------------------------------------------
SELECT
    status,
    COUNT(*) AS count,
    ROUND(COUNT(*) / (SELECT COUNT(*) FROM orders) * 100, 1) AS percentage
FROM orders
GROUP BY status
ORDER BY count DESC;

-- -------------------------------------------------------
-- QUERY 8: Customer Age Group Analysis
-- Business Question: Which age group shops the most?
-- -------------------------------------------------------
SELECT
    CASE
        WHEN c.age BETWEEN 18 AND 25 THEN '18-25'
        WHEN c.age BETWEEN 26 AND 35 THEN '26-35'
        WHEN c.age BETWEEN 36 AND 45 THEN '36-45'
        ELSE '46+'
    END AS age_group,
    COUNT(DISTINCT o.order_id)                                    AS total_orders,
    ROUND(SUM(oi.quantity * oi.unit_price * (1 - oi.discount_pct/100)), 2) AS revenue
FROM orders   o
JOIN customers   c  ON o.customer_id  = c.customer_id
JOIN order_items oi ON o.order_id    = oi.order_id
WHERE o.status = 'Delivered'
GROUP BY age_group
ORDER BY revenue DESC;

-- -------------------------------------------------------
-- QUERY 9: Top 5 Most Valuable Customers (CLV)
-- Business Question: Who are our best customers?
-- -------------------------------------------------------
SELECT
    c.customer_id,
    c.full_name,
    c.city,
    COUNT(DISTINCT o.order_id)                                    AS total_orders,
    ROUND(SUM(oi.quantity * oi.unit_price * (1 - oi.discount_pct/100)), 2) AS total_spent
FROM customers   c
JOIN orders      o  ON c.customer_id  = o.customer_id
JOIN order_items oi ON o.order_id    = oi.order_id
WHERE o.status = 'Delivered'
GROUP BY c.customer_id, c.full_name, c.city
ORDER BY total_spent DESC
LIMIT 5;

-- -------------------------------------------------------
-- QUERY 10: Gender-wise Revenue Split
-- Business Question: Do male or female customers spend more?
-- -------------------------------------------------------
SELECT
    c.gender,
    COUNT(DISTINCT o.order_id)                                    AS total_orders,
    ROUND(SUM(oi.quantity * oi.unit_price * (1 - oi.discount_pct/100)), 2) AS revenue
FROM orders   o
JOIN customers   c  ON o.customer_id  = c.customer_id
JOIN order_items oi ON o.order_id    = oi.order_id
WHERE o.status = 'Delivered'
GROUP BY c.gender
ORDER BY revenue DESC;

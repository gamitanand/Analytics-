# Session 1 — Database Setup & First Query
#CREATE DATABASE  IF NOT EXISTS  DApracticale;
use DApracticale; 
-- 1. Create Tables
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    full_name VARCHAR(100),
    email VARCHAR(120),
    city VARCHAR(60),
    created_at DATE
);

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(60),
    unit_price DECIMAL(10, 2)
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    order_date DATE,
    status VARCHAR(30),
    total_amount DECIMAL(10, 2)
);

CREATE TABLE order_items (
    order_item_id INT PRIMARY KEY,
    order_id INT REFERENCES orders(order_id),
    product_id INT REFERENCES products(product_id),
    quantity INT,
    unit_price DECIMAL(10, 2)
);

-- 2. Insert Customers
INSERT INTO customers (customer_id, full_name, email, city, created_at) VALUES
(1, 'Aarav Patel',   'aarav.patel@example.com',   'Surat',     '2025-11-10'),
(2, 'Ananya Sharma', 'Ananya.S@Example.COM ',     'Ahmedabad', '2025-12-05'),
(3, 'Rohan Desai',   'rohan.desai@example.com',   'Vadodara',  '2026-01-14'),
(4, 'Meera Nair',    'meera.nair@example.com',    NULL,        '2026-02-02'),
(5, 'Vikram Joshi',  NULL,                        'Surat',     '2026-03-19'),
(6, 'Priya Mehta',   'priya.mehta@example.org',   'Rajkot',    '2026-04-08');

-- 3. Insert Products
INSERT INTO products (product_id, product_name, category, unit_price) VALUES
(101, 'Basmati Rice 5kg',   'Grains',    450.00),
(102, 'Toor Dal 2kg',       'Pulses',    320.00),
(103, 'Groundnut Oil 5L',   'Oils',      950.00),
(104, 'Organic Jaggery 1kg','Sweeteners',140.00),
(105, 'Assam Tea 500g',     'Beverages', 280.00);

-- 4. Insert Orders
INSERT INTO orders (order_id, customer_id, order_date, status, total_amount) VALUES
(1001, 1, '2026-01-05', 'COMPLETED', 5400.00),
(1002, 1, '2026-02-12', 'COMPLETED', 6200.00),
(1003, 1, '2026-06-18', 'COMPLETED', 3100.00),
(1004, 2, '2026-01-20', 'COMPLETED', 1900.00),
(1005, 2, '2026-03-15', 'CANCELLED', 1200.00),
(1006, 2, '2026-06-22', 'COMPLETED', 4500.00),
(1007, 3, '2026-02-28', 'COMPLETED', 11200.00),
(1008, 4, '2026-04-10', 'COMPLETED', 1450.00),
(1009, 5, '2026-05-03', 'COMPLETED', 2800.00),
(1010, 6, '2026-07-01', 'COMPLETED', 5400.00);

-- 5. Insert Order Items
INSERT INTO order_items (order_item_id, order_id, product_id, quantity, unit_price) VALUES
(1,  1001, 103, 4, 950.00),
(2,  1001, 101, 2, 450.00),
(3,  1001, 104, 5, 140.00),
(4,  1002, 103, 5, 950.00),
(5,  1002, 102, 3, 320.00),
(6,  1002, 105, 1, 280.00),
(7,  1003, 101, 4, 450.00),
(8,  1003, 102, 2, 320.00),
(9,  1004, 103, 2, 950.00),
(10, 1006, 101, 10, 450.00),
(11, 1007, 103, 10, 950.00),
(12, 1007, 105, 6, 280.00),
(13, 1008, 101, 2, 450.00),
(14, 1008, 104, 4, 140.00),
(15, 1009, 105, 10, 280.00),
(16, 1010, 103, 4, 950.00),
(17, 1010, 101, 2, 450.00),
(18, 1010, 104, 5, 140.00);
SELECT customer_id, full_name, city FROM customers;


# Session 2 — WHERE Filtering & Operators

SELECT *
FROM orders
WHERE status = 'COMPLETED'
  AND order_date >= '2026-01-01';

#Session 3 — Pattern Matching & Null Handling


SELECT customer_id, full_name, COALESCE(city, 'Unknown') AS city
FROM customers
WHERE full_name LIKE 'A%'
  AND email IS NOT NULL;

#Session 4 — Sorting, Aliasing & Deduplication

    
SELECT DISTINCT city
FROM customers
ORDER BY city ASC
LIMIT 10;


#Session 5 — Conditional Logic (CASE)

SELECT
    order_id,
    total_amount,
    CASE
        WHEN total_amount >= 5000 THEN 'High'
        WHEN total_amount >= 1500 THEN 'Medium'
        ELSE 'Low'
    END AS order_tier
FROM orders;

# Sessions 6–11: Aggregations, Joins & Subqueries Session 6 — Core Aggregates (COUNT, SUM, AVG, MIN, MAX)


SELECT
    COUNT(*) AS total_orders,
    SUM(total_amount) AS gross_revenue,
    AVG(total_amount) AS avg_order_value
FROM orders
WHERE status = 'COMPLETED';


# Session 7 — GROUP BY & HAVING

SELECT
    customer_id,
    COUNT(*) AS order_count,
    SUM(total_amount) AS lifetime_spend
FROM orders
GROUP BY customer_id
HAVING SUM(total_amount) >= 10000;

# Session 8 — INNER JOIN & LEFT JOIN

SELECT
    c.customer_id,
    c.full_name,
    COUNT(o.order_id) AS orders_placed,
    COALESCE(SUM(o.total_amount), 0) AS total_spent
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.full_name;

# Session 9 — Multi-Table Joins

SELECT
    o.order_id,
    c.full_name,
    p.product_name,
    oi.quantity * oi.unit_price AS line_total
FROM order_items oi
JOIN orders o ON oi.order_id = o.order_id
JOIN customers c ON o.customer_id = c.customer_id
JOIN products p ON oi.product_id = p.product_id;

# Session 10 — Set Operators (UNION, INTERSECT, EXCEPT)

SELECT customer_id FROM orders WHERE order_date >= '2026-01-01'
INTERSECT  
SELECT customer_id FROM orders WHERE order_date >= '2026-06-01';


# Session 11 — Subqueries (IN, EXISTS, Scalar)


SELECT full_name
FROM customers c
WHERE EXISTS (
    SELECT 1
    FROM orders o
    WHERE o.customer_id = c.customer_id
      AND o.total_amount > 10000
);


#Sessions 12–17: Dates, Strings, CTEs & Window Functions 
    #Session 12 — Date & Time Truncation
SELECT
    DATE_FORMAT(order_date, '%Y-%m-01') AS order_month,
    SUM(total_amount) AS monthly_revenue
FROM orders
GROUP BY DATE_FORMAT(order_date, '%Y-%m-01')
ORDER BY order_month;

# Session 13 — String Cleaning & Parsing

SELECT
    TRIM(LOWER(email)) AS normalized_email,
    TRIM(SUBSTRING_INDEX(email, '@', -1)) AS domain
FROM customers;

SELECT
    TRIM(LOWER(email)) AS normalized_email,
    TRIM(SUBSTRING_INDEX(email, '@', -1)) AS domain
FROM customers;

# Session 14 — Common Table Expressions (CTEs)


WITH customer_totals AS (
    SELECT customer_id, SUM(total_amount) AS spend
    FROM orders
    GROUP BY customer_id
)
SELECT * FROM customer_totals WHERE spend > 5000;

# Session 15 — Ranking Windows (ROW_NUMBER, DENSE_RANK)

SELECT
    customer_id,
    order_id,
    total_amount,
    DENSE_RANK() OVER (
        PARTITION BY customer_id
        ORDER BY total_amount DESC
    ) AS spend_rank
FROM orders;

# Session 16 — Running Totals & Moving Averages

SELECT
    order_date,
    SUM(total_amount) AS daily_revenue,
    SUM(SUM(total_amount)) OVER (ORDER BY order_date) AS cumulative_revenue
FROM orders
GROUP BY order_date
ORDER BY order_date;

#Session 17 — Period-over-Period (LAG / LEAD)

WITH monthly AS (
    SELECT
        DATE_FORMAT(order_date, '%Y-%m-01') AS month_start,
        SUM(total_amount) AS revenue
    FROM orders
    GROUP BY DATE_FORMAT(order_date, '%Y-%m-01')
)
SELECT
    month_start,
    revenue,
    LAG(revenue) OVER (ORDER BY month_start) AS prev_revenue,
    revenue - LAG(revenue) OVER (ORDER BY month_start) AS mom_change
FROM monthly
ORDER BY month_start;
#Sessions 18–22: Data Quality, Modeling, Tuning & Capstone
   #Session 18 — Deduplication with Window Functions

WITH ranked AS (
    SELECT
        *,
        ROW_NUMBER() OVER (
            PARTITION BY customer_id, order_date, total_amount
            ORDER BY order_id DESC
        ) AS rn
    FROM orders
)
SELECT * FROM ranked WHERE rn = 1;


#Session 19 — Cohort Retention Basics

WITH first_orders AS (
    SELECT
        customer_id,
        DATE_FORMAT(MIN(order_date), '%Y-%m-01') AS cohort_month
    FROM orders
    GROUP BY customer_id
)
SELECT
    f.cohort_month,
    DATE_FORMAT(o.order_date, '%Y-%m-01') AS active_month,
    COUNT(DISTINCT o.customer_id) AS active_customers
FROM first_orders f
JOIN orders o ON f.customer_id = o.customer_id
GROUP BY f.cohort_month, DATE_FORMAT(o.order_date, '%Y-%m-01')
ORDER BY f.cohort_month, active_month;

#Session 20 — Analytical ViewsSession 20 — Analytical Views

CREATE OR REPLACE VIEW vw_daily_kpis AS
SELECT
    order_date,
    COUNT(DISTINCT order_id) AS orders,
    COUNT(DISTINCT customer_id) AS buyers,
    SUM(total_amount) AS revenue
FROM orders
WHERE status = 'COMPLETED'
GROUP BY order_date;

#Session 21 — Indexing & Query Hygiene

CREATE INDEX idx_orders_customer_date
ON orders (customer_id, order_date);

EXPLAIN ANALYZE
SELECT customer_id, SUM(total_amount)
FROM orders
WHERE order_date >= '2026-01-01'
GROUP BY customer_id;


# Session 22 — Executive Capstone Query (RFM + Top Category)

WITH customer_rfm AS (
    SELECT
        customer_id,
        MAX(order_date) AS last_order_date,
        COUNT(order_id) AS frequency,
        SUM(total_amount) AS monetary,
        NTILE(4) OVER (ORDER BY SUM(total_amount) DESC) AS monetary_quartile
    FROM orders
    WHERE status = 'COMPLETED'
    GROUP BY customer_id
)
SELECT
    c.full_name,
    r.frequency,
    r.monetary,
    r.monetary_quartile,
    CASE r.monetary_quartile
        WHEN 1 THEN 'VIP'
        WHEN 2 THEN 'Growth'
        WHEN 3 THEN 'Core'
        ELSE 'At-Risk / Low'
    END AS segment
FROM customer_rfm r
JOIN customers c ON r.customer_id = c.customer_id
ORDER BY r.monetary DESC;


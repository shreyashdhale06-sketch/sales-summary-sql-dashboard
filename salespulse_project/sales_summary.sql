-- SalesPulse: Sales Summary Dashboard
-- Database: SQLite 3 (also adaptable to PostgreSQL/MySQL with minor syntax changes)
-- Grain: one row per product line within an order.
-- Revenue is calculated as quantity * unit_price.

DROP TABLE IF EXISTS sales;
CREATE TABLE sales (
    order_id       TEXT NOT NULL,
    order_date     DATE NOT NULL,
    customer_name  TEXT NOT NULL,
    region         TEXT NOT NULL,
    product_name   TEXT NOT NULL,
    category       TEXT NOT NULL,
    quantity       INTEGER NOT NULL CHECK (quantity > 0),
    unit_price     REAL NOT NULL CHECK (unit_price >= 0)
);

-- Fictional sample transactions used by the dashboard.
INSERT INTO sales (order_id, order_date, customer_name, region, product_name, category, quantity, unit_price) VALUES
    ('ORD-01-02', '2025-01-01', 'Diya Desai', 'East', 'Office Chair', 'Furniture', 4, 273.11),
    ('ORD-01-05', '2025-01-07', 'Myra Singh', 'South', 'Cotton Hoodie', 'Apparel', 1, 50.94),
    ('ORD-01-05', '2025-01-07', 'Myra Singh', 'South', 'Noise-Cancel Headphones', 'Electronics', 2, 175.13),
    ('ORD-01-03', '2025-01-14', 'Meera Joshi', 'West', 'Cotton Hoodie', 'Apparel', 4, 45.22),
    ('ORD-01-03', '2025-01-14', 'Meera Joshi', 'West', 'Standing Desk', 'Furniture', 3, 531.69),
    ('ORD-01-01', '2025-01-17', 'Anaya Shah', 'South', 'Premium Pen Pack', 'Stationery', 3, 23.19),
    ('ORD-01-01', '2025-01-17', 'Anaya Shah', 'South', 'Standing Desk', 'Furniture', 3, 487.57),
    ('ORD-01-04', '2025-01-18', 'Sara Kapoor', 'North', 'Laptop Pro 14', 'Electronics', 2, 1312.52),
    ('ORD-02-05', '2025-02-08', 'Vivaan Mehta', 'East', 'Cotton Hoodie', 'Apparel', 3, 44.61),
    ('ORD-02-05', '2025-02-08', 'Vivaan Mehta', 'East', 'Wireless Mouse', 'Electronics', 2, 37.56),
    ('ORD-02-03', '2025-02-11', 'Aditya Verma', 'North', 'Laptop Pro 14', 'Electronics', 3, 1264.34),
    ('ORD-02-03', '2025-02-11', 'Aditya Verma', 'North', 'Premium Pen Pack', 'Stationery', 3, 22.27),
    ('ORD-02-04', '2025-02-16', 'Aarav Sharma', 'South', 'Notebook Set', 'Stationery', 1, 19.06),
    ('ORD-02-02', '2025-02-20', 'Reyansh Nair', 'West', 'Noise-Cancel Headphones', 'Electronics', 4, 189.03),
    ('ORD-02-01', '2025-02-21', 'Arjun Kulkarni', 'East', 'Standing Desk', 'Furniture', 4, 531.66),
    ('ORD-02-01', '2025-02-21', 'Arjun Kulkarni', 'East', 'Wireless Mouse', 'Electronics', 4, 32.66),
    ('ORD-03-01', '2025-03-03', 'Sara Kapoor', 'West', 'Office Chair', 'Furniture', 3, 277.33),
    ('ORD-03-01', '2025-03-03', 'Sara Kapoor', 'West', 'Standing Desk', 'Furniture', 2, 499.21),
    ('ORD-03-02', '2025-03-11', 'Myra Singh', 'North', 'Noise-Cancel Headphones', 'Electronics', 3, 168.31),
    ('ORD-03-03', '2025-03-19', 'Isha Patel', 'South', 'Smart Watch', 'Electronics', 3, 193.53),
    ('ORD-03-03', '2025-03-19', 'Isha Patel', 'South', 'Standing Desk', 'Furniture', 3, 480.0),
    ('ORD-03-04', '2025-03-24', 'Anaya Shah', 'East', 'Standing Desk', 'Furniture', 4, 531.07),
    ('ORD-03-05', '2025-03-24', 'Diya Desai', 'West', 'Office Chair', 'Furniture', 3, 242.32),
    ('ORD-03-05', '2025-03-24', 'Diya Desai', 'West', 'Standing Desk', 'Furniture', 4, 480.12),
    ('ORD-04-03', '2025-04-02', 'Kabir Rao', 'East', 'Cotton Hoodie', 'Apparel', 3, 50.39),
    ('ORD-04-03', '2025-04-02', 'Kabir Rao', 'East', 'Standing Desk', 'Furniture', 1, 491.83),
    ('ORD-04-02', '2025-04-09', 'Vivaan Mehta', 'South', 'Noise-Cancel Headphones', 'Electronics', 1, 191.73),
    ('ORD-04-04', '2025-04-14', 'Arjun Kulkarni', 'West', 'Wireless Mouse', 'Electronics', 3, 36.9),
    ('ORD-04-01', '2025-04-19', 'Aarav Sharma', 'North', 'Cotton Hoodie', 'Apparel', 4, 47.88),
    ('ORD-04-01', '2025-04-19', 'Aarav Sharma', 'North', 'Noise-Cancel Headphones', 'Electronics', 4, 170.88),
    ('ORD-04-05', '2025-04-22', 'Reyansh Nair', 'North', 'Premium Pen Pack', 'Stationery', 1, 24.16),
    ('ORD-04-05', '2025-04-22', 'Reyansh Nair', 'North', 'Running Shoes', 'Apparel', 2, 90.82),
    ('ORD-05-01', '2025-05-09', 'Anaya Shah', 'South', 'Noise-Cancel Headphones', 'Electronics', 4, 182.49),
    ('ORD-05-01', '2025-05-09', 'Anaya Shah', 'South', 'Smart Watch', 'Electronics', 3, 194.85),
    ('ORD-05-04', '2025-05-12', 'Sara Kapoor', 'North', 'Smart Watch', 'Electronics', 1, 225.51),
    ('ORD-05-03', '2025-05-15', 'Meera Joshi', 'West', 'Running Shoes', 'Apparel', 3, 99.86),
    ('ORD-05-03', '2025-05-15', 'Meera Joshi', 'West', 'Wireless Mouse', 'Electronics', 2, 33.48),
    ('ORD-05-02', '2025-05-16', 'Diya Desai', 'East', 'Office Chair', 'Furniture', 4, 260.65),
    ('ORD-05-05', '2025-05-19', 'Myra Singh', 'South', 'Cotton Hoodie', 'Apparel', 3, 51.57),
    ('ORD-05-05', '2025-05-19', 'Myra Singh', 'South', 'Smart Watch', 'Electronics', 4, 195.0),
    ('ORD-06-04', '2025-06-05', 'Aarav Sharma', 'South', 'Cotton Hoodie', 'Apparel', 4, 47.64),
    ('ORD-06-01', '2025-06-06', 'Arjun Kulkarni', 'East', 'Cotton Hoodie', 'Apparel', 3, 46.99),
    ('ORD-06-01', '2025-06-06', 'Arjun Kulkarni', 'East', 'Office Chair', 'Furniture', 2, 251.82),
    ('ORD-06-05', '2025-06-10', 'Vivaan Mehta', 'East', 'Noise-Cancel Headphones', 'Electronics', 4, 175.32),
    ('ORD-06-05', '2025-06-10', 'Vivaan Mehta', 'East', 'Standing Desk', 'Furniture', 1, 547.15),
    ('ORD-06-02', '2025-06-12', 'Reyansh Nair', 'West', 'Running Shoes', 'Apparel', 1, 95.28),
    ('ORD-06-03', '2025-06-17', 'Aditya Verma', 'North', 'Laptop Pro 14', 'Electronics', 2, 1239.88),
    ('ORD-06-03', '2025-06-17', 'Aditya Verma', 'North', 'Office Chair', 'Furniture', 4, 274.8),
    ('ORD-07-03', '2025-07-04', 'Isha Patel', 'South', 'Laptop Pro 14', 'Electronics', 2, 1323.47),
    ('ORD-07-03', '2025-07-04', 'Isha Patel', 'South', 'Running Shoes', 'Apparel', 1, 100.33),
    ('ORD-07-01', '2025-07-11', 'Sara Kapoor', 'West', 'Laptop Pro 14', 'Electronics', 1, 1155.51),
    ('ORD-07-01', '2025-07-11', 'Sara Kapoor', 'West', 'Office Chair', 'Furniture', 3, 243.3),
    ('ORD-07-02', '2025-07-16', 'Myra Singh', 'North', 'Standing Desk', 'Furniture', 2, 561.03),
    ('ORD-07-05', '2025-07-24', 'Diya Desai', 'West', 'Cotton Hoodie', 'Apparel', 2, 51.64),
    ('ORD-07-05', '2025-07-24', 'Diya Desai', 'West', 'Laptop Pro 14', 'Electronics', 3, 1203.89),
    ('ORD-07-04', '2025-07-26', 'Anaya Shah', 'East', 'Wireless Mouse', 'Electronics', 4, 37.55),
    ('ORD-08-03', '2025-08-04', 'Kabir Rao', 'East', 'Noise-Cancel Headphones', 'Electronics', 3, 178.35),
    ('ORD-08-03', '2025-08-04', 'Kabir Rao', 'East', 'Notebook Set', 'Stationery', 2, 19.22),
    ('ORD-08-04', '2025-08-09', 'Arjun Kulkarni', 'West', 'Office Chair', 'Furniture', 1, 267.53),
    ('ORD-08-05', '2025-08-10', 'Reyansh Nair', 'North', 'Office Chair', 'Furniture', 3, 244.53),
    ('ORD-08-05', '2025-08-10', 'Reyansh Nair', 'North', 'Running Shoes', 'Apparel', 2, 99.33),
    ('ORD-08-01', '2025-08-12', 'Aarav Sharma', 'North', 'Cotton Hoodie', 'Apparel', 4, 51.17),
    ('ORD-08-01', '2025-08-12', 'Aarav Sharma', 'North', 'Premium Pen Pack', 'Stationery', 3, 22.39),
    ('ORD-08-02', '2025-08-24', 'Vivaan Mehta', 'South', 'Laptop Pro 14', 'Electronics', 3, 1215.08),
    ('ORD-09-01', '2025-09-03', 'Anaya Shah', 'South', 'Premium Pen Pack', 'Stationery', 4, 25.08),
    ('ORD-09-01', '2025-09-03', 'Anaya Shah', 'South', 'Running Shoes', 'Apparel', 2, 97.48),
    ('ORD-09-02', '2025-09-05', 'Diya Desai', 'East', 'Noise-Cancel Headphones', 'Electronics', 3, 179.8),
    ('ORD-09-03', '2025-09-10', 'Meera Joshi', 'West', 'Premium Pen Pack', 'Stationery', 2, 22.73),
    ('ORD-09-03', '2025-09-10', 'Meera Joshi', 'West', 'Wireless Mouse', 'Electronics', 2, 36.56),
    ('ORD-09-04', '2025-09-14', 'Sara Kapoor', 'North', 'Cotton Hoodie', 'Apparel', 3, 48.31),
    ('ORD-09-05', '2025-09-15', 'Myra Singh', 'South', 'Cotton Hoodie', 'Apparel', 3, 51.37),
    ('ORD-09-05', '2025-09-15', 'Myra Singh', 'South', 'Noise-Cancel Headphones', 'Electronics', 4, 172.82),
    ('ORD-10-04', '2025-10-05', 'Aarav Sharma', 'South', 'Standing Desk', 'Furniture', 3, 510.3),
    ('ORD-10-01', '2025-10-07', 'Arjun Kulkarni', 'East', 'Laptop Pro 14', 'Electronics', 1, 1236.11),
    ('ORD-10-01', '2025-10-07', 'Arjun Kulkarni', 'East', 'Notebook Set', 'Stationery', 1, 17.52),
    ('ORD-10-03', '2025-10-10', 'Aditya Verma', 'North', 'Standing Desk', 'Furniture', 4, 505.14),
    ('ORD-10-03', '2025-10-10', 'Aditya Verma', 'North', 'Wireless Mouse', 'Electronics', 3, 37.28),
    ('ORD-10-05', '2025-10-11', 'Vivaan Mehta', 'East', 'Cotton Hoodie', 'Apparel', 3, 45.98),
    ('ORD-10-05', '2025-10-11', 'Vivaan Mehta', 'East', 'Smart Watch', 'Electronics', 2, 207.86),
    ('ORD-10-02', '2025-10-17', 'Reyansh Nair', 'West', 'Premium Pen Pack', 'Stationery', 2, 22.73),
    ('ORD-11-01', '2025-11-07', 'Sara Kapoor', 'West', 'Cotton Hoodie', 'Apparel', 4, 47.04),
    ('ORD-11-01', '2025-11-07', 'Sara Kapoor', 'West', 'Notebook Set', 'Stationery', 1, 17.45),
    ('ORD-11-03', '2025-11-19', 'Isha Patel', 'South', 'Laptop Pro 14', 'Electronics', 4, 1230.79),
    ('ORD-11-03', '2025-11-19', 'Isha Patel', 'South', 'Smart Watch', 'Electronics', 3, 215.88),
    ('ORD-11-04', '2025-11-20', 'Anaya Shah', 'East', 'Standing Desk', 'Furniture', 3, 515.78),
    ('ORD-11-02', '2025-11-21', 'Myra Singh', 'North', 'Office Chair', 'Furniture', 3, 239.7),
    ('ORD-11-05', '2025-11-25', 'Diya Desai', 'West', 'Noise-Cancel Headphones', 'Electronics', 2, 171.05),
    ('ORD-11-05', '2025-11-25', 'Diya Desai', 'West', 'Premium Pen Pack', 'Stationery', 3, 24.91),
    ('ORD-12-04', '2025-12-13', 'Arjun Kulkarni', 'West', 'Premium Pen Pack', 'Stationery', 4, 23.36),
    ('ORD-12-02', '2025-12-17', 'Vivaan Mehta', 'South', 'Noise-Cancel Headphones', 'Electronics', 4, 186.84),
    ('ORD-12-03', '2025-12-21', 'Kabir Rao', 'East', 'Noise-Cancel Headphones', 'Electronics', 4, 172.16),
    ('ORD-12-03', '2025-12-21', 'Kabir Rao', 'East', 'Wireless Mouse', 'Electronics', 2, 37.12),
    ('ORD-12-01', '2025-12-23', 'Aarav Sharma', 'North', 'Office Chair', 'Furniture', 4, 242.17),
    ('ORD-12-01', '2025-12-23', 'Aarav Sharma', 'North', 'Smart Watch', 'Electronics', 2, 205.13),
    ('ORD-12-05', '2025-12-23', 'Reyansh Nair', 'North', 'Notebook Set', 'Stationery', 2, 17.98),
    ('ORD-12-05', '2025-12-23', 'Reyansh Nair', 'North', 'Office Chair', 'Furniture', 4, 277.88);

-- QUERY 1: Which product categories generate the most revenue?
-- SUM calculates revenue; COUNT(DISTINCT) counts orders rather than line items.
-- HAVING removes categories whose revenue does not exceed the business threshold.
SELECT category,
       SUM(quantity * unit_price) AS total_revenue,
       SUM(quantity) AS units_sold,
       COUNT(DISTINCT order_id) AS order_count
FROM sales
GROUP BY category
HAVING SUM(quantity * unit_price) > 1000
ORDER BY total_revenue DESC;

-- QUERY 2: What is the average order value and total revenue by region?
-- First calculate each order's value, then aggregate those order totals by region.
WITH order_totals AS (
    SELECT order_id, region, SUM(quantity * unit_price) AS order_value
    FROM sales
    GROUP BY order_id, region
)
SELECT region,
       SUM(order_value) AS total_revenue,
       AVG(order_value) AS average_order_value,
       COUNT(*) AS order_count,
       MIN(order_value) AS smallest_order,
       MAX(order_value) AS largest_order
FROM order_totals
GROUP BY region
HAVING SUM(order_value) > 1000
ORDER BY total_revenue DESC;

-- QUERY 3: How are sales performing month by month?
-- strftime extracts year-month in SQLite; GROUP BY creates one row per month.
SELECT strftime('%Y-%m', order_date) AS sales_month,
       SUM(quantity * unit_price) AS monthly_revenue,
       COUNT(DISTINCT order_id) AS order_count,
       SUM(quantity) AS units_sold
FROM sales
GROUP BY strftime('%Y-%m', order_date)
HAVING SUM(quantity * unit_price) > 0
ORDER BY sales_month;

-- QUERY 4: Which individual products have meaningful sales?
-- MIN and MAX show the lowest and highest recorded unit price for each product.
SELECT product_name, category,
       SUM(quantity * unit_price) AS total_revenue,
       SUM(quantity) AS units_sold,
       MIN(unit_price) AS min_unit_price,
       MAX(unit_price) AS max_unit_price
FROM sales
GROUP BY product_name, category
HAVING SUM(quantity * unit_price) > 500
ORDER BY total_revenue DESC;

-- QUERY 5: Which customers contribute the most revenue?
-- COUNT(DISTINCT) measures orders per customer; HAVING filters high-value customers.
SELECT customer_name,
       SUM(quantity * unit_price) AS customer_revenue,
       COUNT(DISTINCT order_id) AS order_count,
       AVG(quantity * unit_price) AS average_line_value
FROM sales
GROUP BY customer_name
HAVING SUM(quantity * unit_price) > 1000
ORDER BY customer_revenue DESC;

-- QUERY 6: Which region-category combinations perform best?
-- Grouping by two dimensions supports a regional product-mix comparison.
SELECT region, category,
       SUM(quantity * unit_price) AS total_revenue,
       SUM(quantity) AS units_sold,
       COUNT(DISTINCT order_id) AS order_count
FROM sales
GROUP BY region, category
HAVING SUM(quantity * unit_price) > 300
ORDER BY region, total_revenue DESC;

-- QUERY 7: What are the overall summary statistics?
-- Demonstrates SUM, AVG, COUNT, MIN and MAX on the full dataset.
SELECT SUM(quantity * unit_price) AS total_revenue,
       AVG(quantity * unit_price) AS average_line_value,
       COUNT(DISTINCT order_id) AS total_orders,
       SUM(quantity) AS total_units_sold,
       MIN(unit_price) AS lowest_unit_price,
       MAX(unit_price) AS highest_unit_price
FROM sales;
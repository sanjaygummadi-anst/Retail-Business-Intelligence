-- MySQL 8. Run sections separately. Keep existing data intact.
CREATE DATABASE IF NOT EXISTS retail_analytics CHARACTER SET utf8mb4;
USE retail_analytics;
CREATE TABLE IF NOT EXISTS orders (
 row_id INT PRIMARY KEY, order_id VARCHAR(30), order_date DATE, ship_date DATE,
 ship_mode VARCHAR(50), customer_id VARCHAR(30), customer_name VARCHAR(150),
 segment VARCHAR(50), country_region VARCHAR(100), city VARCHAR(100),
 state_province VARCHAR(100), postal_code VARCHAR(20), region VARCHAR(50),
 product_id VARCHAR(50), category VARCHAR(100), sub_category VARCHAR(100),
 product_name TEXT, sales DECIMAL(15,4), quantity INT,
 discount DECIMAL(6,4), profit DECIMAL(15,4)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
SHOW VARIABLES LIKE 'secure_file_priv';
SELECT COUNT(*) AS existing_rows FROM orders;

-- Optional import. Only uncomment for an EMPTY table. Put the UTF-8 CSV in
-- the permitted server directory and update the path. Requires FILE privilege.
-- For Unix line endings change the line terminator to backslash-n.
/*
LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/orders_utf8.csv'
INTO TABLE orders CHARACTER SET utf8mb4
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"'
LINES TERMINATED BY '\r\n' IGNORE 1 ROWS;
SHOW WARNINGS LIMIT 10;
*/

-- Expected: 10194 | 5111 | 804 | 2326534.35 | 292296.81 | 38654
SELECT COUNT(*) AS line_count, COUNT(DISTINCT order_id) AS order_count,
 COUNT(DISTINCT customer_id) AS customers, ROUND(SUM(sales),2) AS revenue,
 ROUND(SUM(profit),2) AS profit, SUM(quantity) AS units FROM orders;

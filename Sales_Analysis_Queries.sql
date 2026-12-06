CREATE DATABASE sales_analysis;
USE sales_analysis;
SELECT DATABASE();
USE sales_analysis;

SHOW COLUMNS FROM raw_sales;
SELECT COUNT(*) 
FROM raw_sales;

USE sales_analysis;
TRUNCATE TABLE raw_sales;
SELECT COUNT(*) FROM raw_sales;

USE sales_analysis;
SHOW CREATE TABLE raw_sales;
SELECT COUNT(*) AS total_records
FROM sales_analysis.raw_sales;

SELECT
    COUNT(*) AS total_records,
    SUM(CASE WHEN `Order ID` IS NULL THEN 1 ELSE 0 END) AS missing_order_id,
    SUM(CASE WHEN `Customer ID` IS NULL THEN 1 ELSE 0 END) AS missing_customer_id,
    SUM(CASE WHEN `Sales` IS NULL THEN 1 ELSE 0 END) AS missing_sales,
    SUM(CASE WHEN `Profit` IS NULL THEN 1 ELSE 0 END) AS missing_profit
FROM raw_sales;

SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT `Row ID`) AS unique_row_ids
FROM raw_sales;

SELECT
    SUM(CASE WHEN `Sales` < 0 THEN 1 ELSE 0 END) AS negative_sales,
    SUM(CASE WHEN `Profit` < 0 THEN 1 ELSE 0 END) AS negative_profit,
    SUM(CASE WHEN `Quantity` <= 0 THEN 1 ELSE 0 END) AS invalid_quantity
FROM raw_sales;

SELECT
    `Sub-Category`,
    SUM(`Profit`) AS total_profit
FROM raw_sales
GROUP BY `Sub-Category`
ORDER BY total_profit ASC;

SELECT
    ROUND(SUM(`Sales`), 2) AS total_sales,
    ROUND(SUM(`Profit`), 2) AS total_profit,
    COUNT(DISTINCT `Order ID`) AS total_orders,
    COUNT(DISTINCT `Customer ID`) AS total_customers,
    SUM(`Quantity`) AS total_quantity
FROM raw_sales;

SELECT
    `Category`,
    ROUND(SUM(`Sales`), 2) AS total_sales,
    ROUND(SUM(`Profit`), 2) AS total_profit
FROM raw_sales
GROUP BY `Category`
ORDER BY total_sales DESC;

SELECT
    `Region`,
    ROUND(SUM(`Sales`), 2) AS total_sales,
    ROUND(SUM(`Profit`), 2) AS total_profit
FROM raw_sales
GROUP BY `Region`
ORDER BY total_sales DESC;

SELECT
    `Segment`,
    ROUND(SUM(`Sales`), 2) AS total_sales,
    ROUND(SUM(`Profit`), 2) AS total_profit
FROM raw_sales
GROUP BY `Segment`
ORDER BY total_sales DESC;

SELECT
    `Product Name`,
    ROUND(SUM(`Sales`), 2) AS total_sales
FROM raw_sales
GROUP BY `Product Name`
ORDER BY total_sales DESC
LIMIT 10;

SELECT
    DATE_FORMAT(
        STR_TO_DATE(`Order Date`, '%m/%d/%Y'),
        '%Y-%m'
    ) AS sales_month,
    ROUND(SUM(`Sales`), 2) AS monthly_sales
FROM raw_sales
GROUP BY sales_month
ORDER BY sales_month;

SELECT
    YEAR(STR_TO_DATE(`Order Date`, '%m/%d/%Y')) AS sales_year,
    ROUND(SUM(`Sales`), 2) AS total_sales,
    ROUND(SUM(`Profit`), 2) AS total_profit
FROM raw_sales
GROUP BY sales_year
ORDER BY sales_year;

SELECT
    `Discount`,
    COUNT(*) AS total_orders,
    ROUND(SUM(`Sales`), 2) AS total_sales,
    ROUND(SUM(`Profit`), 2) AS total_profit
FROM raw_sales
GROUP BY `Discount`
ORDER BY `Discount`;

SELECT
    `Customer Name`,
    COUNT(DISTINCT `Order ID`) AS total_orders,
    ROUND(SUM(`Sales`), 2) AS total_sales,
    ROUND(SUM(`Profit`), 2) AS total_profit
FROM raw_sales
GROUP BY `Customer ID`, `Customer Name`
ORDER BY total_sales DESC
LIMIT 10;

SELECT
    `Product Name`,
    ROUND(SUM(`Sales`), 2) AS total_sales,
    ROUND(SUM(`Profit`), 2) AS total_profit
FROM raw_sales
GROUP BY `Product Name`
HAVING SUM(`Profit`) < 0
ORDER BY total_profit ASC
LIMIT 10;

SELECT
    `Category`,
    ROUND(SUM(`Sales`), 2) AS total_sales,
    ROUND(SUM(`Profit`), 2) AS total_profit,
    ROUND(
        (SUM(`Profit`) / SUM(`Sales`)) * 100,
        2
    ) AS profit_margin_percentage
FROM raw_sales
GROUP BY `Category`
ORDER BY profit_margin_percentage DESC;

SELECT
    COUNT(DISTINCT `Order ID`) AS total_orders,
    ROUND(SUM(`Sales`), 2) AS total_sales,
    ROUND(
        SUM(`Sales`) / COUNT(DISTINCT `Order ID`),
        2
    ) AS average_order_value
FROM raw_sales;

SELECT
    `Sub-Category`,
    ROUND(SUM(`Sales`), 2) AS total_sales,
    ROUND(SUM(`Profit`), 2) AS total_profit
FROM raw_sales
GROUP BY `Sub-Category`
ORDER BY total_sales DESC;

SELECT
    `State`,
    ROUND(SUM(`Sales`), 2) AS total_sales,
    ROUND(SUM(`Profit`), 2) AS total_profit
FROM raw_sales
GROUP BY `State`
ORDER BY total_sales DESC
LIMIT 5;

SELECT
    `City`,
    `State`,
    ROUND(SUM(`Sales`), 2) AS total_sales,
    ROUND(SUM(`Profit`), 2) AS total_profit
FROM raw_sales
GROUP BY `City`, `State`
ORDER BY total_sales DESC
LIMIT 10;

SELECT
    ROUND(SUM(`Sales`), 2) AS total_sales,
    ROUND(SUM(`Profit`), 2) AS total_profit,
    ROUND(
        SUM(`Profit`) / SUM(`Sales`) * 100,
        2
    ) AS overall_profit_margin
FROM raw_sales;

SELECT
    `Order ID`,
    ROUND(SUM(`Sales`), 2) AS order_sales,
    ROUND(SUM(`Profit`), 2) AS order_profit
FROM raw_sales
GROUP BY `Order ID`
ORDER BY order_sales DESC
LIMIT 10;

SELECT
    `Ship Mode`,
    COUNT(DISTINCT `Order ID`) AS total_orders,
    ROUND(SUM(`Sales`), 2) AS total_sales,
    ROUND(SUM(`Profit`), 2) AS total_profit
FROM raw_sales
GROUP BY `Ship Mode`
ORDER BY total_sales DESC;

SELECT
    `Ship Mode`,
    ROUND(
        AVG(
            DATEDIFF(
                STR_TO_DATE(`Ship Date`, '%m/%d/%Y'),
                STR_TO_DATE(`Order Date`, '%m/%d/%Y')
            )
        ),
        2
    ) AS average_shipping_days
FROM raw_sales
GROUP BY `Ship Mode`
ORDER BY average_shipping_days;

SELECT
    `Customer ID`,
    `Customer Name`,
    COUNT(DISTINCT `Order ID`) AS total_orders,
    ROUND(SUM(`Sales`), 2) AS total_sales
FROM raw_sales
GROUP BY `Customer ID`, `Customer Name`
HAVING COUNT(DISTINCT `Order ID`) > 5
ORDER BY total_orders DESC
LIMIT 10;

SELECT
    `Product Name`,
    ROUND(AVG(`Sales`), 2) AS average_sales,
    COUNT(*) AS total_records
FROM raw_sales
GROUP BY `Product Name`
ORDER BY average_sales DESC
LIMIT 10;

SELECT
    `State`,
    ROUND(SUM(`Profit`), 2) AS total_profit
FROM raw_sales
GROUP BY `State`
ORDER BY total_profit DESC
LIMIT 5;

SELECT
    `Region`,
    `Category`,
    ROUND(SUM(`Sales`), 2) AS total_sales,
    ROUND(SUM(`Profit`), 2) AS total_profit
FROM raw_sales
GROUP BY `Region`, `Category`
ORDER BY `Region`, total_sales DESC;

SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT `Row ID`) AS unique_row_ids,
    MIN(`Order Date`) AS first_order_date,
    MAX(`Order Date`) AS last_order_date
FROM raw_sales;

SELECT
    `Order Date`,
    STR_TO_DATE(`Order Date`, '%m/%d/%Y') AS converted_date
FROM raw_sales
LIMIT 20;

SELECT
    MIN(STR_TO_DATE(`Order Date`, '%m/%d/%Y')) AS first_order_date,
    MAX(STR_TO_DATE(`Order Date`, '%m/%d/%Y')) AS last_order_date
FROM raw_sales;

SELECT
    COUNT(*) AS total_records,
    SUM(
        STR_TO_DATE(`Order Date`, '%m/%d/%Y') IS NULL
    ) AS invalid_order_dates,
    SUM(
        STR_TO_DATE(`Ship Date`, '%m/%d/%Y') IS NULL
    ) AS invalid_ship_dates
FROM raw_sales;

CREATE TABLE cleaned_sales (
    row_id INT,
    order_id VARCHAR(30),
    order_date DATE,
    ship_date DATE,
    ship_mode VARCHAR(30),
    customer_id VARCHAR(30),
    customer_name VARCHAR(100),
    segment VARCHAR(30),
    country VARCHAR(50),
    city VARCHAR(100),
    state VARCHAR(100),
    postal_code VARCHAR(20),
    region VARCHAR(30),
    product_id VARCHAR(30),
    category VARCHAR(50),
    sub_category VARCHAR(50),
    product_name VARCHAR(255),
    sales DECIMAL(12,4),
    quantity INT,
    discount DECIMAL(5,4),
    profit DECIMAL(12,4)
);

INSERT INTO cleaned_sales (
    row_id, order_id, order_date, ship_date,
    ship_mode, customer_id, customer_name,
    segment, country, city, state, postal_code,
    region, product_id, category, sub_category,
    product_name, sales, quantity, discount, profit
)
SELECT
    `Row ID`,
    `Order ID`,
    STR_TO_DATE(`Order Date`, '%m/%d/%Y'),
    STR_TO_DATE(`Ship Date`, '%m/%d/%Y'),
    `Ship Mode`,
    `Customer ID`,
    `Customer Name`,
    `Segment`,
    `Country`,
    `City`,
    `State`,
    CAST(`Postal Code` AS CHAR),
    `Region`,
    `Product ID`,
    `Category`,
    `Sub-Category`,
    `Product Name`,
    `Sales`,
    `Quantity`,
    `Discount`,
    `Profit`
FROM raw_sales;

SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT row_id) AS unique_row_ids,
    MIN(order_date) AS first_order_date,
    MAX(order_date) AS last_order_date
FROM cleaned_sales;

SELECT
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    SUM(quantity) AS total_quantity,
    ROUND(AVG(discount) * 100, 2) AS average_discount_percentage,
    SUM(CASE WHEN profit < 0 THEN 1 ELSE 0 END) AS loss_records
FROM cleaned_sales;

DESCRIBE cleaned_sales;

SELECT * FROM cleaned_sales;
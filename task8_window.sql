/*Create Database*/
CREATE DATABASE superstore_db;
USE superstore_db;
/*Verify Data*/
SELECT * FROM superstoreorders LIMIT 5;
/*Check Column Names*/
DESCRIBE superstoreorders;
/*Base Aggregation*/
SELECT
    customer_name,
    SUM(sales) AS total_sales
FROM superstoreorders
GROUP BY customer_name
ORDER BY total_sales DESC;
/*Rank Customers by Region*/
SELECT
    region,
    customer_name,
    SUM(sales) AS total_sales,
    ROW_NUMBER() OVER (
        PARTITION BY region
        ORDER BY SUM(sales) DESC
    ) AS row_num
FROM superstoreorders
GROUP BY region, customer_name;
/*Compare RANK and DENSE_RANK*/
SELECT
    region,
    customer_name,
    SUM(sales) AS total_sales,
    RANK() OVER (
        PARTITION BY region
        ORDER BY SUM(sales) DESC
    ) AS rank_val,
    DENSE_RANK() OVER (
        PARTITION BY region
        ORDER BY SUM(sales) DESC
    ) AS dense_rank_val
FROM superstoreorders
GROUP BY region, customer_name;
/*Running Total of Sales*/
SELECT
    order_date,
    SUM(sales) AS daily_sales,
    SUM(SUM(sales)) OVER (
        ORDER BY order_date
    ) AS running_total
FROM superstoreorders
GROUP BY order_date
ORDER BY order_date;
/*Month-on-Month (MoM) Growth using LAG*/
WITH monthly_sales AS (
    SELECT
        DATE_FORMAT(order_date, '%Y-%m-01') AS month,
        SUM(sales) AS total_sales
    FROM superstoreorders
    GROUP BY month
)
SELECT
    month,
    total_sales,
    LAG(total_sales) OVER (ORDER BY month) AS prev_month_sales,
    ROUND(
        (total_sales - LAG(total_sales) OVER (ORDER BY month))
        / LAG(total_sales) OVER (ORDER BY month) * 100,
        2
    ) AS mom_growth_percent
FROM monthly_sales;
/*Top 3 Products per Category (CTE)*/
WITH product_sales AS (
    SELECT
        category,
        product_name,
        SUM(sales) AS total_sales
    FROM superstoreorders
    GROUP BY category, product_name
),
ranked_products AS (
    SELECT
        *,
        DENSE_RANK() OVER (
            PARTITION BY category
            ORDER BY total_sales DESC
        ) AS rank_val
    FROM product_sales
)
SELECT *
FROM ranked_products
WHERE rank_val <= 3;


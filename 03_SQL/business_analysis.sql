SELECT
    category,
    sub_category,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    SUM(quantity) AS total_quantity,
    ROUND(SUM(profit) / NULLIF(SUM(sales), 0) * 100, 2)
        AS profit_margin,
    ROUND(AVG(discount) * 100, 2) AS avg_discount
FROM orders
GROUP BY category, sub_category
ORDER BY total_profit ASC;


SELECT
    CASE
        WHEN discount = 0 THEN 'No Discount'
        WHEN discount <= 0.10 THEN '01-10%'
        WHEN discount <= 0.20 THEN '11-20%'
        WHEN discount <= 0.30 THEN '21-30%'
        WHEN discount <= 0.40 THEN '31-40%'
        ELSE 'Above 40%'
    END AS discount_range,
    COUNT(*) AS order_lines,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(SUM(profit) / NULLIF(SUM(sales), 0) * 100, 2)
        AS profit_margin
FROM orders
GROUP BY discount_range
ORDER BY MIN(discount);


SELECT
    region,
    COUNT(DISTINCT order_id) AS total_orders,
    COUNT(DISTINCT customer_id) AS customers,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(SUM(profit) / NULLIF(SUM(sales), 0) * 100, 2)
        AS profit_margin,
    ROUND(
        SUM(sales) * 100 / SUM(SUM(sales)) OVER(),
        2
    ) AS revenue_contribution
FROM orders
GROUP BY region
ORDER BY total_profit DESC;


WITH yearly_sales AS (
    SELECT
        YEAR(order_date) AS sales_year,
        SUM(sales) AS total_sales,
        SUM(profit) AS total_profit,
        COUNT(DISTINCT order_id) AS total_orders
    FROM orders
    GROUP BY YEAR(order_date)
),
growth AS (
    SELECT *,
        LAG(total_sales) OVER (
            ORDER BY sales_year
        ) AS previous_sales,
        LAG(total_profit) OVER (
            ORDER BY sales_year
        ) AS previous_profit
    FROM yearly_sales
)
SELECT
    sales_year,
    ROUND(total_sales, 2) AS revenue,
    ROUND(total_profit, 2) AS profit,
    total_orders,
    ROUND(
        (total_sales - previous_sales)
        / NULLIF(previous_sales, 0) * 100, 2
    ) AS sales_growth_pct,
    ROUND(
        (total_profit - previous_profit)
        / NULLIF(previous_profit, 0) * 100, 2
    ) AS profit_growth_pct
FROM growth
ORDER BY sales_year;



SELECT
    customer_id,
    customer_name,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(SUM(sales), 2) AS total_revenue,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(
        SUM(profit) / NULLIF(SUM(sales), 0) * 100,
        2
    ) AS profit_margin,
    ROUND(
        SUM(sales) / COUNT(DISTINCT order_id),
        2
    ) AS avg_order_value,
    DENSE_RANK() OVER (
        ORDER BY SUM(sales) DESC
    ) AS customer_rank
FROM orders
GROUP BY customer_id, customer_name
ORDER BY total_revenue DESC
LIMIT 10;
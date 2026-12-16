-- name: totals
SELECT ROUND(SUM(sales),2) AS sales, ROUND(SUM(profit),2) AS profit,
       ROUND(100.0*SUM(profit)/SUM(sales),1) AS margin_pct,
       COUNT(DISTINCT order_id) AS orders
FROM orders;

-- name: category
SELECT category AS category, ROUND(SUM(sales),2) AS sales, ROUND(SUM(profit),2) AS profit,
       ROUND(100.0*SUM(profit)/SUM(sales),1) AS margin_pct
FROM orders
GROUP BY 1
ORDER BY profit DESC;

-- name: region
SELECT region AS region, ROUND(SUM(sales),2) AS sales, ROUND(SUM(profit),2) AS profit,
       ROUND(100.0*SUM(profit)/SUM(sales),1) AS margin_pct
FROM orders
GROUP BY 1
ORDER BY profit DESC;

-- name: sub_category
SELECT sub_category AS sub_category, ROUND(SUM(sales),2) AS sales, ROUND(SUM(profit),2) AS profit,
       ROUND(100.0*SUM(profit)/SUM(sales),1) AS margin_pct
FROM orders
GROUP BY 1
ORDER BY profit DESC;

-- name: discount_band
SELECT CASE WHEN discount=0 THEN '1. None'
            WHEN discount<=0.2 THEN '2. Up to 20%'
            WHEN discount<=0.4 THEN '3. 21-40%'
            ELSE '4. Over 40%' END AS discount_band, ROUND(SUM(sales),2) AS sales, ROUND(SUM(profit),2) AS profit,
       ROUND(100.0*SUM(profit)/SUM(sales),1) AS margin_pct
FROM orders
GROUP BY 1
ORDER BY 1;

-- name: year
SELECT SUBSTR(order_date,1,4) AS year, ROUND(SUM(sales),2) AS sales, ROUND(SUM(profit),2) AS profit,
       ROUND(100.0*SUM(profit)/SUM(sales),1) AS margin_pct
FROM orders
GROUP BY 1
ORDER BY 1;

-- name: month
SELECT SUBSTR(order_date,6,2) AS month, ROUND(SUM(sales),2) AS sales, ROUND(SUM(profit),2) AS profit,
       ROUND(100.0*SUM(profit)/SUM(sales),1) AS margin_pct
FROM orders
GROUP BY 1
ORDER BY 1;

-- name: state
SELECT state AS state, ROUND(SUM(sales),2) AS sales, ROUND(SUM(profit),2) AS profit,
       ROUND(100.0*SUM(profit)/SUM(sales),1) AS margin_pct
FROM orders
GROUP BY 1
ORDER BY profit ASC
LIMIT 5;


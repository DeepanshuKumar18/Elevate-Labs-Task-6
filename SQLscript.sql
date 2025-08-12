select * from details;
select * from orders;

-- 1. total Categories  
select category,count(category) from details
group by category;

-- 2. Total revenue 
SELECT 
    SUM(Amount *Quantity) AS total_revenue
FROM details;

-- 3. Total revenue group by year or months
SELECT 
    EXTRACT(YEAR FROM STR_TO_DATE(o.`Order Date`, '%d-%m-%Y')) AS order_year,
    EXTRACT(MONTH FROM STR_TO_DATE(o.`Order Date`, '%d-%m-%Y')) AS order_month,
    SUM(d.Amount * d.Quantity) AS total_revenue
FROM orders o
JOIN details d ON o.`Order ID` = d.`Order ID`
GROUP BY order_year, order_month;

-- 4. Revenue by city 
SELECT o.City, SUM(d.Amount * d.Quantity) AS total_revenue
FROM orders o
JOIN details d ON o.`Order ID` = d.`Order ID`
GROUP BY o.City;

-- 5. Revenue by State 
SELECT o.State, SUM(d.Amount * d.Quantity) AS total_revenue
FROM orders o
JOIN details d ON o.`Order ID` = d.`Order ID`
GROUP BY o.state;

-- 6. Revenue by category 
SELECT category, SUM(Amount * Quantity) AS total_revenue
FROM details
GROUP BY category;

-- 7. Total_orders
SELECT COUNT(DISTINCT(`Order ID`)) as total_order 
FROM orders;

 -- 8. Total Quantity sold by category 
SELECT category, SUM(Quantity) as total_Quantity
FROM details
GROUP BY category;


-- 9.m Total revenue and Orders from 2018-01-01 to 2018-01-01
SELECT 
    EXTRACT(YEAR FROM STR_TO_DATE(o.`Order Date`, '%d-%m-%Y')) AS order_year,
    EXTRACT(MONTH FROM STR_TO_DATE(o.`Order Date`, '%d-%m-%Y')) AS order_month,
    SUM(d.Amount * d.Quantity) AS total_revenue,
    COUNT(DISTINCT(o.`Order ID`)) AS total_orders
FROM orders o
JOIN details d
    ON o.`Order ID` = d.`Order ID`
WHERE STR_TO_DATE(o.`Order Date`, '%d-%m-%Y') BETWEEN '2018-01-01' AND '2018-06-30'
GROUP BY order_year, order_month
ORDER BY order_year, order_month;








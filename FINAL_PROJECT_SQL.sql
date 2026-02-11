--E-COMMERCE RETURN RATE REDUCTION ANALYSIS
SELECT * FROM eco_data
--TOTAL NUMBER OF ORDERS IN THE E COMMERCE DATASET
SELECT COUNT(*) AS total_orders
FROM eco_data
--TOTAL RETURNED ORDERS
SELECT COUNT(*) AS total_orders,SUM(returns) as total_returns
FROM eco_data
--OVERALL RETURN RATE
SELECT 
    ROUND(SUM(returns) * 100.0 / COUNT(*), 2) AS return_rate_percentage
FROM eco_data;
--CATEGORY-WISE RETURN RATE ANALYSIS
SELECT 
    product_category,
    COUNT(*) AS total_orders,
    SUM(returns) AS total_returns
FROM eco_data
GROUP BY product_category
ORDER BY total_returns DESC;
--PAYMENT METHOD VS RETURNS
SELECT 
    payment_method,
    COUNT(*) AS total_orders,
    SUM(returns) AS total_returns
FROM eco_data
GROUP BY payment_method
ORDER BY total_returns DESC;
--GENDER WISE RETURN BEHAVIOUR
SELECT 
    gender,
    COUNT(*) AS total_orders,
    SUM(returns) AS total_returns
FROM eco_data
GROUP BY gender;
--PRICE IMPACT ON RETURNS
SELECT 
    returns,
    ROUND(AVG(product_price), 2) AS avg_price
FROM eco_data
GROUP BY returns;
--HIGH VALUE RETURNED ORDERS
SELECT top 10
    customer_id,
    customer_name,
    total_purchase_amount
FROM eco_data
WHERE returns = 1
ORDER BY total_purchase_amount DESC
--CUSTOMERS WITH MULTIPLE RETURNS
SELECT 
    customer_id,
    customer_name,
    COUNT(*) AS return_count
FROM eco_data
WHERE returns = 1
GROUP BY customer_id, customer_name
HAVING COUNT(*) > 1
ORDER BY return_count DESC;





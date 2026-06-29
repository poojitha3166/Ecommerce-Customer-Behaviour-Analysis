SELECT COUNT(*) AS Total_Customers
FROM customers;

SELECT COUNT(*) AS Total_Orders
FROM orders;

SELECT ROUND(SUM(payment_value),2) AS Total_Revenue
FROM payments;

SELECT ROUND(AVG(payment_value),2) AS Avg_Order_Value
FROM payments;

SELECT
    payment_type,
    COUNT(*) AS Total_Transactions,
    ROUND(SUM(payment_value),2) AS Revenue
FROM payments
GROUP BY payment_type
ORDER BY Revenue DESC;

SELECT
    order_status,
    COUNT(*) AS Total_Orders
FROM orders
GROUP BY order_status
ORDER BY Total_Orders DESC;

SELECT
    c.customer_id,
    ROUND(SUM(p.payment_value),2) AS Total_Spent
FROM customers c
JOIN orders o
ON c.customer_id=o.customer_id
JOIN payments p
ON o.order_id=p.order_id
GROUP BY c.customer_id
ORDER BY Total_Spent DESC
LIMIT 10;

SELECT
DATE_FORMAT(o.order_purchase_timestamp,'%Y-%m') AS Month,
ROUND(SUM(p.payment_value),2) AS Revenue
FROM orders o
JOIN payments p
ON o.order_id=p.order_id
GROUP BY Month
ORDER BY Month;

SELECT
c.customer_city,
ROUND(SUM(p.payment_value),2) AS Revenue
FROM customers c
JOIN orders o
ON c.customer_id=o.customer_id
JOIN payments p
ON o.order_id=p.order_id
GROUP BY c.customer_city
ORDER BY Revenue DESC
LIMIT 10;

SELECT
ROUND(AVG(customer_total),2) AS Avg_Spending
FROM
(
SELECT
c.customer_id,
SUM(p.payment_value) AS customer_total
FROM customers c
JOIN orders o
ON c.customer_id=o.customer_id
JOIN payments p
ON o.order_id=p.order_id
GROUP BY c.customer_id
)t;

SELECT
c.customer_id,
DATEDIFF(
(SELECT MAX(order_purchase_timestamp) FROM orders),
MAX(o.order_purchase_timestamp)
) AS Recency,
COUNT(DISTINCT o.order_id) AS Frequency,
ROUND(SUM(p.payment_value),2) AS Monetary
FROM customers c
JOIN orders o
ON c.customer_id=o.customer_id
JOIN payments p
ON o.order_id=p.order_id
GROUP BY c.customer_id
ORDER BY Monetary DESC
LIMIT 20;

SELECT
customer_id,
Total_Spent,
CASE
WHEN Total_Spent>=1000 THEN 'High Value'
WHEN Total_Spent>=500 THEN 'Medium Value'
ELSE 'Low Value'
END AS Customer_Segment
FROM
(
SELECT
c.customer_id,
SUM(p.payment_value) AS Total_Spent
FROM customers c
JOIN orders o
ON c.customer_id=o.customer_id
JOIN payments p
ON o.order_id=p.order_id
GROUP BY c.customer_id
)t
ORDER BY Total_Spent DESC;

SELECT
customer_id,
DATEDIFF(
(SELECT MAX(order_purchase_timestamp) FROM orders),
MAX(order_purchase_timestamp)
) AS Days_Inactive
FROM orders
GROUP BY customer_id
HAVING Days_Inactive>=90
ORDER BY Days_Inactive DESC;
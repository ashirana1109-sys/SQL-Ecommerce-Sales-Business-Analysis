USE ShopKart;

-- =====================================
-- SHOPKART E-COMMERCE BUSINESS ANALYSIS
-- =====================================

-- 1. Total Revenue
SELECT SUM(total_amount) AS Total_Revenue
FROM Orders
WHERE order_status = 'Delivered';


-- 2. Top 5 Highest Spending Customers
SELECT
    c.customer_id,
    c.first_name,
    c.last_name,
    SUM(o.total_amount) AS Total_Spending
FROM Customers c
JOIN Orders o ON c.customer_id = o.customer_id
WHERE o.order_status = 'Delivered'
GROUP BY c.customer_id, c.first_name, c.last_name
ORDER BY Total_Spending DESC
LIMIT 5;


-- 3. Best Selling Products
SELECT
    p.product_name,
    SUM(od.quantity) AS Total_Sold
FROM Products p
JOIN Order_Details od ON p.product_id = od.product_id
JOIN Orders o ON od.order_id = o.order_id
WHERE o.order_status = 'Delivered'
GROUP BY p.product_id, p.product_name
ORDER BY Total_Sold DESC;


-- 4. Monthly Revenue
SELECT
    MONTHNAME(order_date) AS Month_Name,
    SUM(total_amount) AS Monthly_Revenue
FROM Orders
WHERE order_status = 'Delivered'
GROUP BY MONTH(order_date), MONTHNAME(order_date)
ORDER BY MONTH(order_date);


-- 5. City-wise Revenue
SELECT
    c.city,
    SUM(o.total_amount) AS Total_Revenue
FROM Customers c
JOIN Orders o ON c.customer_id = o.customer_id
WHERE o.order_status = 'Delivered'
GROUP BY c.city
ORDER BY Total_Revenue DESC;


-- 6. Repeat Customers
SELECT
    c.customer_id,
    c.first_name,
    COUNT(o.order_id) AS Total_Orders
FROM Customers c
JOIN Orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.first_name
HAVING COUNT(o.order_id) >= 2;


-- 7. Payment Method Analysis
SELECT
    payment_method,
    COUNT(*) AS Total_Payments,
    SUM(payment_amount) AS Total_Amount
FROM Payments
WHERE payment_status = 'Success'
GROUP BY payment_method
ORDER BY Total_Amount DESC;


-- 8. Cancelled Orders
SELECT
    COUNT(*) AS Cancelled_Orders,
    SUM(total_amount) AS Cancelled_Order_Value
FROM Orders
WHERE order_status = 'Cancelled';


-- 9. Average Order Value
SELECT
    ROUND(AVG(total_amount), 2) AS Average_Order_Value
FROM Orders
WHERE order_status = 'Delivered';


-- 10. Category-wise Revenue
SELECT
    p.category,
    SUM(od.quantity * od.unit_price) AS Total_Revenue
FROM Products p
JOIN Order_Details od ON p.product_id = od.product_id
JOIN Orders o ON od.order_id = o.order_id
WHERE o.order_status = 'Delivered'
GROUP BY p.category
ORDER BY Total_Revenue DESC;


-- 11. Top 5 Products by Revenue
SELECT
    p.product_name,
    SUM(od.quantity * od.unit_price) AS Total_Revenue
FROM Products p
JOIN Order_Details od ON p.product_id = od.product_id
JOIN Orders o ON od.order_id = o.order_id
WHERE o.order_status = 'Delivered'
GROUP BY p.product_id, p.product_name
ORDER BY Total_Revenue DESC
LIMIT 5;


-- 12. Product-wise Profit Analysis
SELECT
    p.product_name,
    SUM(od.quantity * (od.unit_price - p.cost_price))
    AS Total_Profit
FROM Products p
JOIN Order_Details od ON p.product_id = od.product_id
JOIN Orders o ON od.order_id = o.order_id
WHERE o.order_status = 'Delivered'
GROUP BY p.product_id, p.product_name
ORDER BY Total_Profit DESC;


-- 13. Low Stock Products
SELECT
    product_id,
    product_name,
    stock_quantity
FROM Products
WHERE stock_quantity < 30
ORDER BY stock_quantity ASC;


-- 14. Customers Who Never Ordered
SELECT
    c.customer_id,
    c.first_name,
    c.last_name
FROM Customers c
LEFT JOIN Orders o ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;


-- 15. Payment Status Analysis
SELECT
    payment_status,
    COUNT(*) AS Total_Payments,
    SUM(payment_amount) AS Total_Amount
FROM Payments
GROUP BY payment_status
ORDER BY Total_Amount DESC;
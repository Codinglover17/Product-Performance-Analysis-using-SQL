-- ============================================
-- Project: Product Performance Analysis using SQL
-- Tool: SQL Server (SSMS)
-- Description: Analyze product revenue, popularity, customer behavior, and sales trends
-- ============================================

-- Step 1: Product Revenue Performance

WITH product_sales AS (
    SELECT 
        productid,
        SUM(sales) AS total_revenue
    FROM sales.orders
    GROUP BY productid
)

SELECT 
    p.productid,
    p.productname,
    ps.total_revenue
FROM sales.products p
LEFT JOIN product_sales ps
    ON p.productid = ps.productid
ORDER BY ps.total_revenue DESC;


-- Step 2: Product Popularity (Order Frequency)

SELECT 
    productid,
    COUNT(orderid) AS total_orders
FROM sales.orders
GROUP BY productid
ORDER BY total_orders DESC;


-- Step 3: Customer Purchase Frequency

SELECT 
    customerid,
    COUNT(orderid) AS purchase_frequency
FROM sales.orders
GROUP BY customerid
ORDER BY purchase_frequency DESC;


-- Step 4: Monthly Sales Trend

SELECT 
    YEAR(orderdate) AS order_year,
    MONTH(orderdate) AS order_month,
    SUM(sales) AS monthly_sales
FROM sales.orders
GROUP BY 
    YEAR(orderdate),
    MONTH(orderdate)
ORDER BY 
    order_year,
    order_month;

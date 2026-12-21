-- ========================================================
-- PRIMEOR SOLUTIONS DATA ANALYTICS INTERNSHIP
-- LEVEL 2: SQL ANALYSIS (MySQL / phpMyAdmin)
-- Student Name: Shafwan Arka Putra
-- ========================================================

-- --------------------------------------------------------
-- Task 2.1: Top 10 Profitable Products
-- Retrieve the top 10 products with the highest total profit
-- --------------------------------------------------------
SELECT 
    product_name, 
    ROUND(SUM(profit), 2) AS total_profit
FROM primeor_clean_sql
GROUP BY product_name
ORDER BY total_profit DESC
LIMIT 10;

-- --------------------------------------------------------
-- Task 2.2: Top 10 Customers by Sales
-- Retrieve the top 10 customers based on total sales volume
-- --------------------------------------------------------
SELECT 
    customer_name, 
    ROUND(SUM(sales), 2) AS total_sales
FROM primeor_clean_sql
GROUP BY customer_name
ORDER BY total_sales DESC
LIMIT 10;

-- --------------------------------------------------------
-- Task 2.3: Region-wise Total Sales
-- Calculate total sales aggregated by geographical region
-- --------------------------------------------------------
SELECT 
    region, 
    ROUND(SUM(sales), 2) AS total_sales
FROM primeor_clean_sql
GROUP BY region
ORDER BY total_sales DESC;

-- --------------------------------------------------------
-- Task 2.4: Category-wise Average Profit
-- Calculate the average profit generated per product category
-- --------------------------------------------------------
SELECT 
    category, 
    ROUND(AVG(profit), 2) AS avg_profit
FROM primeor_clean_sql
GROUP BY category
ORDER BY avg_profit DESC;

-- --------------------------------------------------------
-- Task 2.5: Highest Discount Category
-- Identify the product category with the highest average discount offered
-- --------------------------------------------------------
SELECT 
    category, 
    ROUND(AVG(discount), 4) AS avg_discount
FROM primeor_clean_sql
GROUP BY category
ORDER BY avg_discount DESC
LIMIT 1;

-- --------------------------------------------------------
-- Task 2.6: Orders with Negative Profit
-- List all transaction orders that resulted in a financial loss
-- --------------------------------------------------------
SELECT 
    order_id, 
    product_name, 
    sales, 
    discount, 
    profit
FROM primeor_clean_sql
WHERE profit < 0
ORDER BY profit ASC;

-- --------------------------------------------------------
-- Task 2.7: Monthly Sales Trend
-- Analyze monthly sales trend performance over time
-- --------------------------------------------------------
SELECT 
    DATE_FORMAT(order_date, '%Y-%m') AS month,
    ROUND(SUM(sales), 2) AS total_sales
FROM primeor_clean_sql
GROUP BY month
ORDER BY month ASC;

-- --------------------------------------------------------
-- Task 2.8: Market-wise Revenue Analysis
-- Evaluate total revenue generated across different global market segments
-- --------------------------------------------------------
SELECT 
    market, 
    ROUND(SUM(sales), 2) AS total_revenue
FROM primeor_clean_sql
GROUP BY market
ORDER BY total_revenue DESC;

-- --------------------------------------------------------
-- Task 2.9: Top-performing Sub-categories
-- Evaluate sales volume and profitability across product sub-categories
-- --------------------------------------------------------
SELECT 
    sub_category, 
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit
FROM primeor_clean_sql
GROUP BY sub_category
ORDER BY total_sales DESC;

-- --------------------------------------------------------
-- Task 2.10: Ship Mode Usage Analysis
-- Analyze total order counts by shipping mode selection
-- --------------------------------------------------------
SELECT 
    ship_mode, 
    COUNT(order_id) AS total_orders
FROM primeor_clean_sql
GROUP BY ship_mode
ORDER BY total_orders DESC;


========================================================
LEVEL 2 - TASK 3: SHORT BUSINESS INSIGHTS
Student Name: Shafwan Arka Putra
========================================================

1. Highest Revenue Generating Market:
   • The APAC (Asia-Pacific) and US markets generate the highest total revenue among all global market segments, contributing the largest share to total sales.

2. Least Profitable Categories:
   • The "Furniture" category (specifically "Tables" and "Bookcases" sub-categories) is the least profitable. This is primarily driven by aggressive discounting strategies which resulted in negative profit margins on multiple orders.

3. Most Commonly Used Shipping Mode:
   • "Standard Class" is the most preferred and frequently used shipping mode by customers, accounting for the highest volume of order shipments due to its cost-effective pricing.

4. Top Performing Products:
   • High-end technology products (such as Smart Phones and Copiers) generate both the highest sales volume and the largest net profit margins.

5. Discount vs Profitability Impact:
   • Orders offering discounts above 20% show a strong correlation with negative profit margins, indicating that current promotional discount rates need optimization.
CREATE TABLE products (
    Order_ID VARCHAR(20) PRIMARY KEY,
    Customer_ID VARCHAR(20),
    Product_Category VARCHAR(50),
    Product_Name VARCHAR(50),
    Quantity INT,
    Unit_Price_USD NUMERIC(10,2),
    Discount_Percent INT,
    Shipping_City VARCHAR(100),
    Order_Status VARCHAR(50),
    Customer_Rating INT,
    Payment_Method VARCHAR(50),
    Country VARCHAR(50),
    Order_Dates DATE
);

SELECT * FROM products;

-- Q1: What is the total gross revenue (total sales value before discounts) across all orders?
SELECT SUM(unit_price_usd * quantity) AS gross_revenue
FROM products;

-- Q2: What is the total discount amount given and the total net revenue generated after discounts across all orders?
SELECT
    ROUND(SUM(quantity * unit_price_usd), 2) AS gross_revenue,
    ROUND(SUM(quantity * unit_price_usd * (discount_percent / 100.0)), 2) AS total_discount_given,
    ROUND(SUM(quantity * unit_price_usd * (1 - discount_percent / 100.0)), 2) AS net_revenue
FROM products;

-- Q3: Which product categories generate the highest total net revenue and order volume?
SELECT Product_Category, SUM(Unit_Price_USD) AS L
FROM products
GROUP BY Product_Category
ORDER BY L DESC;

-- Q4: What is the order count for each product category?
SELECT Product_Category, COUNT(Order_ID) AS count_order
FROM products
GROUP BY Product_Category
ORDER BY count_order DESC;

-- Q5: Create or replace a view for category performance and query it ordered by total orders.
CREATE OR REPLACE VIEW vw_category_performance AS
SELECT
    Product_Category,
    COUNT(Order_ID) AS total_orders,
    SUM(Quantity) AS total_units_sold,
    ROUND(SUM(quantity * unit_price_usd * (1 - discount_percent / 100.0)), 2) AS net_revenue
FROM products
GROUP BY Product_Category;

SELECT * FROM vw_category_performance
ORDER BY total_orders DESC;

-- Q6: Retrieve all rows from products where quantity is 3 or more, sorted from highest to lowest unit_price_usd.
SELECT * FROM products
WHERE quantity >= 3
ORDER BY unit_price_usd DESC;

-- Q7: Find the total count of unique product_category values in the products table.
SELECT COUNT(DISTINCT(product_category)) FROM products;

-- Q8: Calculate total_orders for each product_category and show categories where total_orders is greater than 1450.
SELECT product_category, COUNT(order_id) AS total_orders
FROM products
GROUP BY product_category
HAVING COUNT(order_id) > 1450
ORDER BY COUNT(order_id) DESC;

-- Q9: Calculate the average unit_price_usd for each product_category, rounded to 2 decimal places, ordered from highest to lowest.
SELECT product_category, ROUND(AVG(unit_price_usd), 2) AS avg_price
FROM products
GROUP BY product_category
ORDER BY avg_price DESC;

-- Q10: Retrieve order_id, product_category, and discount_percent for orders where discount_percent is greater than 20.
SELECT order_id, product_category, discount_percent
FROM products
WHERE (discount_percent > 20);

-- Q11: Retrieve the top 3 categories with the highest total_units_sold (SUM(quantity)).
SELECT product_category, SUM(quantity) AS total_units_sold
FROM products
GROUP BY product_category
ORDER BY total_units_sold DESC
LIMIT 3;

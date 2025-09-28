--  Highest sales as per month 
SELECT TO_CHAR(t.date, 'Month') as month_name,SUM(f.quantity) as units, SUM(f.total_price) as sales
FROM fact_table as f
JOIN time as t ON f.time_id = t.time_id
GROUP BY month_name
ORDER BY sales DESC;


-- Top 10 customers by spending 
SELECT c.customer_id, c.name, SUM(f.total_price) as amount_spend
FROM fact_table as f
JOIN customers as c ON f.customer_id = c.customer_id
GROUP BY c.customer_id, c.name
ORDER BY amount_spend DESC
LIMIT 10;


-- Percentage of payments were done via each transaction type (Cash, Card, mobile etc)
SELECT py.trans_type, COUNT(*) AS total_payments, ROUND(COUNT(*) * 100/SUM(COUNT(*))OVER(), 2) AS percentage
FROM fact_table AS f
JOIN payments as py ON f.payment_id = py.payment_id
GROUP BY trans_type
ORDER BY percentage;


-- Average order value over time(year)
SELECT EXTRACT(YEAR FROM t.date) as year, SUM(f.total_price)/COUNT(DISTINCT f.payment_id) as AOV
FROM fact_table as f
JOIN time as t ON f.time_id = t.time_id
GROUP BY EXTRACT(YEAR FROM t.date)
ORDER BY year;

-- Customers with the highest orders in last 6 months and amount spend by them
SELECT f.customer_id, c.name, COUNT(DISTINCT f.payment_id) AS num_of_order, SUM(f.total_price) as total_spend
FROM fact_table as f
JOIN customers as c ON f.customer_id = c.customer_id
JOIN time as t ON f.time_id = t.time_id
WHERE date >=(SELECT MAX(date) FROM time) - INTERVAL '6 months'
GROUP BY f.customer_id, c.name
HAVING 	COUNT(DISTINCT f.payment_id) > 1
ORDER BY total_spend DESC;


-- Supplier products that bring in most revenue
SELECT p.supplier, SUM(f.total_price) as revenue
FROM fact_table AS f
JOIN products AS p ON f.product_id = p.product_id
GROUP BY p.supplier
ORDER BY revenue DESC;


-- Best selling products by volume 
SELECT f.product_id, p.product_name, SUM(f.quantity) AS units_sold
FROM fact_table as f
JOIN products as p ON f.product_id = p.product_id
GROUP BY f.product_id, p.product_name
ORDER BY units_sold DESC;


-- Customers lifetime value
SELECT f.customer_id, c.name, SUM(f.total_price) as lifetime_value, COUNT(f.payment_id) as num_of_order
FROM fact_table AS f
JOIN customers as c ON f.customer_id = c.customer_id
GROUP BY f.customer_id, c.name
ORDER BY lifetime_value DESC;


-- Daily sales by store and products.
SELECT t.date, f.store_id, p.product_name, SUM(f.quantity) as units, SUM(f.total_price) as sales
FROM fact_table as f
JOIN time as t ON f.time_id = t.time_id
JOIN products as p on f.product_id = p.product_id
GROUP BY date, f.store_id, product_name
ORDER BY date, f.store_id, product_name;


-- Top 10 products by revenue in last 90 days.
SELECT p.product_name, t.date, SUM(f.total_price) as sales
FROM fact_table as f
JOIN products as p ON f.product_id = p.product_id
JOIN time as t ON f.time_id = t.time_id
WHERE date >= (SELECT MAX(date) FROM time) - INTERVAL '90 days'
GROUP BY product_name, date
ORDER BY sales DESC
LIMIT 10;





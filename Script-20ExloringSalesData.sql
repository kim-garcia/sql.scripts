-- Check the type of data

SELECT * FROM customers LIMIT 10;  
SELECT * FROM products LIMIT 10; 
SELECT * FROM orders LIMIT 10; 

-- List customers

Select id, company,city from customers;

-- Find the most expensive products

select product_name, list_price
from products p 
order by list_price DESC 
LIMIT 10;

-- Amount of orders
SELECT COUNT(*) FROM orders;

-- Calculate total quantiy*price
SELECT order_id,
       product_id,
       quantity,
       unit_price,
       (quantity * unit_price) AS line_total
FROM order_details
LIMIT 10;

-- Orders made by Year
SELECT status_id, 
       COUNT(*) AS Total_orders
FROM orders 
WHERE order_date BETWEEN '2023-01-01' AND '2023-12-31'
GROUP BY status_id
ORDER BY Total_orders DESC;



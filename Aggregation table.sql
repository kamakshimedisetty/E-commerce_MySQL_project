USE ecommerce_db;                                        /* This query i used to represent  customers who spending above average price*/
SELECT c.customer_name                               
FROM customer c                                              
JOIN purchase pu ON c.customer_id = pu.customer_id
JOIN product p ON pu.product_id = p.product_id
GROUP BY c.customer_name
HAVING SUM(p.price * pu.quantity) >
       (SELECT AVG(price) FROM product);
       
SELECT AVG(price) AS average_price     /*this query i used to represent average product price*/
FROM product;   
    
SELECT c.customer_name,                             /* this query i used to represent customers with more than one purchase*/
       COUNT(pu.purchase_id) AS purchase_count
FROM customer c
JOIN purchase pu ON c.customer_id = pu.customer_id
GROUP BY c.customer_name
HAVING COUNT(pu.purchase_id) > 1; 

SELECT pd.category,         /* it represent category wise total sales*/
       SUM(p.price * pu.quantity) AS category_sales
FROM product_description pd
JOIN product p ON pd.product_id = p.product_id
JOIN purchase pu ON p.product_id = pu.product_id
GROUP BY pd.category;   

SELECT p.product_name,                                  /* Top selling products*/
       SUM(pu.quantity) AS total_sold
FROM product p
JOIN purchase pu ON p.product_id = pu.product_id
GROUP BY p.product_name
ORDER BY total_sold DESC;

SELECT c.customer_name,                               /* High value customers */
       SUM(p.price * pu.quantity) AS total_spent
FROM customer c
JOIN purchase pu ON c.customer_id = pu.customer_id
JOIN product p ON pu.product_id = p.product_id
GROUP BY c.customer_name
HAVING SUM(p.price * pu.quantity) > 50000;

SELECT c.customer_name                     /*customers who bought only low-cost products*/
FROM customer c
JOIN purchase pu ON c.customer_id = pu.customer_id
JOIN product p ON pu.product_id = p.product_id
GROUP BY c.customer_name
HAVING MAX(p.price) < 10000;


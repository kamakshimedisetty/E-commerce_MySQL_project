USE ecommerce_db;
SELECT c.customer_name,  /* this query i used to represent which customer purchased which product*/
       p.product_name,
       p.price,
       pu.quantity
FROM customer c
JOIN purchase pu ON c.customer_id = pu.customer_id
JOIN product p ON pu.product_id = p.product_id;

SELECT c.customer_name,                   /*this query i used to represent customers and total amount spend*/
       SUM(p.price * pu.quantity) AS total_spent
FROM customer c
JOIN purchase pu ON c.customer_id = pu.customer_id
JOIN product p ON pu.product_id = p.product_id
GROUP BY c.customer_name;

SELECT c.customer_name,           /* customer order history(my orders page)*/
       p.product_name,
       pu.quantity,
       pu.purchase_date
FROM customer c
JOIN purchase pu ON c.customer_id = pu.customer_id
JOIN product p ON pu.product_id = p.product_id;

SELECT c.customer_name, p.product_name /* it represent all customers(putchased or not)*/
FROM customer c
LEFT JOIN purchase pu ON c.customer_id = pu.customer_id
LEFT JOIN product p ON pu.product_id = p.product_id;

SELECT DISTINCT c.customer_name          /*Customers buying premium products*/
FROM customer c
JOIN purchase pu ON c.customer_id = pu.customer_id
JOIN product p ON pu.product_id = p.product_id
WHERE p.price > 40000;
SELECT 
	c.id,
	c.first_name,
	o.order_id,
	o.sales
FROM customers AS c
INNER JOIN orders AS o 
on c.id = o.customer_id


SELECT 
	c.id,
	c.first_name,
	o.order_id,
	o.sales
FROM customers AS c
LEFT JOIN orders AS o 
on c.id = o.customer_id

SELECT 
	c.id,
	c.first_name,
	o.order_id,
	o.sales
FROM customers AS c
RIGHT JOIN orders AS o
on c.id = o.customer_id

SELECT 
    c.id,
    c.first_name,
    o.order_id,
    o.sales
FROM customers AS c
JOIN orders AS o
    ON c.id = o.customer_id;

SELECT 
    c.id,
    c.first_name,
    o.order_id,
    o.sales
FROM customers AS c
FULL OUTER JOIN orders AS o
    ON c.id = o.customer_id

SELECT id FROM customers
WHERE id = 2
UNION
SELECT customer_id FROM orders 
WHERE customer_id = 2
ORDER BY id


SELECT id FROM customers
WHERE id = 2
UNION ALL 
SELECT customer_id FROM orders 
WHERE customer_id = 2
ORDER BY id

SELECT * 
FROM customers
RIGHT JOIN orders 
ON customers.id = orders.customer_id
WHERE customers.id is NULL


SELECT * 
FROM customers
LEFT JOIN orders 
ON customers.id = orders.customer_id
WHERE orders.customer_id is NULL
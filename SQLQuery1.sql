SELECT 
	country,
	SUM(score) AS total_score,
	SUM(id) AS total_costumers
FROM customers
GROUP BY country

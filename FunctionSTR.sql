SELECT 
first_name,
country,	
CONCAT(first_name, '-', country) AS name_country,
UPPER(first_name) AS up_name,
LOWER(first_name) AS low_name
FROM customers

SELECT
	first_name,
	LEN(first_name) len_name,
	LEN(TRIM(first_name)) len_trim_name,
	LEN(first_name) - LEN(TRIM(first_name)) flag
FROM customers
WHERE LEN(first_name) != LEN(TRIM(first_name))

SELECT
'2009-18-03'  AS old_born,
REPLACE('2009-18-03', '-', '/') AS new_born

SELECT 
first_name,
LEFT(TRIM(first_name),2) first_2_chart,
RIGHT(first_name,2) last_2_chart
FROM customers

SELECT
first_name,
SUBSTRING(TRIM(first_name),2,4) sub_name
FROM customers
--mulai dari barin 2 sampai baris 4--


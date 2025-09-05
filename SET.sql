SELECT 
FirstName,
LastName
FROM Sales.Customers

UNION

SELECT 
FirstName,
LastName
FROM Sales.Employees

SELECT 
FirstName,
LastName
FROM Sales.Employees

EXCEPT

SELECT 
FirstName,
LastName
FROM Sales.Customers

SELECT 
FirstName,
LastName
FROM Sales.Customers

INTERSECT

SELECT
firstName,
LastName
FROM Sales.Employees
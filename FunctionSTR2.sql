--FORMAAT AND CASTING--

SELECT
DATENAME(month, OrderDate)  AS OrderDate,
COUNT(*) NumberOfOrders
FROM Sales.Orders
GROUP BY DATENAME(month, OrderDate)

SELECT 
OrderID,
CreationTime,
FORMAT(CreationTime, 'dd') dd,
FORMAT(CreationTime, 'ddd') ddd,
FORMAT(CreationTime, 'dddd') dddd,
FORMAT(CreationTime, 'yy') yy,
FORMAT(CreationTime, 'yyy') yyy,
FORMAT(CreationTime, 'yyyy') yyyy,
FORMAT(CreationTime, 'MM-dd-yyy') USA_Format,
FORMAT(CreationTime, 'yyyy-MM-dd') EURO_Format
FROM Sales.Orders

SELECT 
OrderID,
CreationTime,
'Day' + FORMAT(CreationTime, 'ddd MMM') +
' Q' + DATENAME(quarter, CreationTime) + ' ' +
FORMAT(CreationTime, 'yyyy hh:mm:ss tt') AS CustomFormat
FROM Sales.Orders

SELECT 
FORMAT(Orderdate, 'MMM yy') OrderDate,
Count(*)
From Sales.Orders
Group By FORMAT(Orderdate, 'MMM yy')

--syntax Convert
SELECT 
CONVERT(DATE, CreationTime) AS [DATETIME TO DATE CONVERT],
CONVERT(VARCHAR, CreationTime, 32) AS [USA.STYLE 32],
CONVERT(VARCHAR, CreationTime, 34) AS [EURO.STYLE 34]
FROM Sales.Orders

SELECT
CAST(CreationTime AS DATE) [DATETIME TO DATE],
CAST('2025-08-20' AS DATETIME2 ) [STR TO DATETIME],
CreationTime
FROM Sales.Orders

--Calculations--

SELECT
OrderID,
OrderDate,
DATEADD(year, 2 , OrderDate) TwoYearsLater,
DATEADD(month, 4 , OrderDate) FOuerMonthsLater,
DATEADD(day, 1, OrderDate) OneDaysLater
FROM Sales.Orders

SELECT
MONTH(OrderDate) AS OrderDate,
AVG(DATEDIFF(day, OrderDate, ShipDate)) Dat2Ship
FROM Sales.Orders
GROUP BY MONTH(OrderDate)

SELECT 
OrderID,
OrderDate CurrentOrderDate,
LAG(OrderDate) OVER (ORDER BY OrderDate) PreviousOrderDate,
DATEDIFF(day,LAG(OrderDate) OVER (ORDER BY OrderDate), OrderDate) NumberOfDays
FROM Sales.Orders

--Validation--
SELECT
--CAST(OrderDate AS DATE) OrderDate,
	OrderDate,
	ISDATE(OrderDate),
	CASE WHEN ISDATE(OrderDate) = 1 THEN CAST(OrderDate AS DATE)
		ELSE '9999-01-01'
	END NewOrderdate
FROM 
(
	SELECT '2025-08-20' AS OrderDate UNION
	SELECT '2025-08-21' UNION
	SELECT '2025-08-23' UNION
	SELECT '2025-08'
)t


SELECT 
ROUND(3.516, 2) round_2,
ROUND(3.516, 1) round_1,
ROUND(3.516, 0) round_0

SELECT
ABS(-10),
ABS(10),
-10

SELECT 
OrderID,
CreationTime,
'2025-08-31' HardCoded,
GETDATE() today
FROM Sales.Orders

--PART EXTRACTION--
SELECT 
OrderID,
CreationTime,
--DATETRUNC EXAMPLES--
DATETRUNC(hour, CreationTime) hour_dt,
DATETRUNC(minute, CreationTime) minute_dt,
DATETRUNC(day, CreationTime) day_dt,
DATETRUNC(month, CreationTime) month_dt,
--DATENAME EXAMPLES--
DATENAME(year, CreationTime) year_dn,
DATENAME(month, CreationTime) month_dn,
DATENAME(weekday, CreationTime) weekday_dn,
DATENAME(day, CreationTime) day_dn,
--DATEPART EXAMPLES--
DATEPART(year, CreationTime) year_db,
DATEPART(month, CreationTime) month_db,
DATEPART(day, CreationTime) day_db,
DATEPART(hour, CreationTime) hour_db,
DATEPART(week, CreationTime) week_db,
DATEPART(quarter, CreationTime) quarter_db,
YEAR(CreationTime) year,
MONTH(CreationTime) month,
DAY(CreationTime) day
FROM Sales.Orders


SELECT
OrderID,
CreationTime,
EOMONTH(CreationTime) EndOfMonth,
CAST(DATETRUNC(month ,CreationTime) AS Date ) StartOfMonth
FROM Sales.Orders
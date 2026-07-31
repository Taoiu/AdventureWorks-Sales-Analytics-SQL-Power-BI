select * from FactResellerSales
                            --Executive Overview
--1 What is the total sales revenue?

SELECT SUM(SalesAmount) AS Total_Sales 
FROM FactInternetSales

--2 How many orders were placed?

SELECT COUNT(DISTINCT SalesOrderNumber) Total_Orders
FROM FactInternetSales

--3 What is the total Profit?

SELECT SUM(SalesAmount - TotalProductCost)  AS Profit
FROM FactInternetSales

--5 What is the Profit margin?

SELECT ROUND(SUM(SalesAmount - TotalProductCost) *100 /SUM(SalesAmount) ,2) AS Profit
FROM FactInternetSales

                             --Sales Performance

--6 Which year generated the highest revenue?

SELECT d.CalendarYear,SUM(f.SalesAmount) Total_Sales
FROM FactInternetSales f
JOIN DimDate d
ON d.DateKey=f.OrderDateKey
GROUP BY d.CalendarYear
ORDER BY Total_Sales DESC

--7 Which month recorder the highest sales?

SELECT d.EnglishMonthName,SUM(f.SalesAmount) Total_Sales
FROM FactInternetSales f
JOIN DimDate d
ON d.DateKey=f.OrderDateKey
GROUP BY d.EnglishMonthName
ORDER BY Total_Sales DESC

--8 What are the monthly sales trends?

SELECT d.CalendarYear,d.MonthNumberOfYear,d.EnglishMonthName,SUM(f.SalesAmount) Total_Sales
FROM FactInternetSales f
JOIN DimDate d
ON d.DateKey=f.OrderDateKey
GROUP BY d.CalendarYear,d.MonthNumberOfYear,d.EnglishMonthName
ORDER BY d.MonthNumberOfYear

--9 Which quarter had the highest revenue?

SELECT d.CalendarQuarter,SUM(f.SalesAmount) Total_Sales
FROM FactInternetSales f
JOIN DimDate d
ON d.DateKey=f.OrderDateKey
GROUP BY d.CalendarQuarter
ORDER BY Total_Sales DESC

--10 How has sales performance changed year over year?

SELECT d.CalendarYear,SUM(f.SalesAmount) Total_Sales
FROM FactInternetSales f
JOIN DimDate d
ON d.DateKey=f.OrderDateKey
GROUP BY d.CalendarYear
ORDER BY d.CalendarYear

                         --Product Analysis

--11 What are the top 10 best-selling products?

SELECT TOP 10 f.ProductKey,d.EnglishProductName,SUM(SalesAmount) Total_Sales
FROM FactInternetSales f
JOIN DimProduct d
ON f.ProductKey=d.ProductKey
GROUP BY f.ProductKey,d.EnglishProductName
ORDER BY Total_Sales DESC

--12 Which product categories generate the highest sales?


SELECT * FROM DimProductSubcategory
SELECT * FROM FactInternetSales

--13 Which products are the most profitable?
SELECT f.productkey,d.EnglishProductName,(f.SalesAmount-f.TotalProductCost) AS Profit
FROM FactInternetSales f
JOIN DimProduct d
ON f.ProductKey=d.ProductKey
GROUP BY f.productkey,d.EnglishProductName,(f.SalesAmount-f.TotalProductCost) 
ORDER BY Profit DESC

--14 Which products have the lowest sales?

SELECT f.productkey,d.EnglishProductName,SUM(f.SalesAmount) AS Sales
FROM FactInternetSales f
JOIN DimProduct d
ON f.ProductKey=d.ProductKey
GROUP BY f.productkey,d.EnglishProductName 
ORDER BY Sales 


                          --Customer Analysis
--16 Who are the top 10 customers by revenue?
SELECT f.CustomerKey,d.FirstName,d.MiddleName,d.LastName,SUM(SalesAmount) Total_Sales
FROM FactInternetSales f
JOIN DimCustomer d
ON f.CustomerKey=d.CustomerKey
GROUP BY f.CustomerKey,d.FirstName,d.MiddleName,d.LastName
ORDER BY Total_Sales DESC

--17 Which customer segment generates the highest sales?

SELECT d.EnglishOccupation,SUM(SalesAmount) Total_Sales
FROM FactInternetSales f
JOIN DimCustomer d
ON f.CustomerKey=d.CustomerKey
GROUP BY d.EnglishOccupation
ORDER BY Total_Sales DESC

--18 Which countries have the highest number of customers?
SELECT g.EnglishCountryRegionName,COUNT(DISTINCT f.CustomerKey) Total_Customers
FROM FactInternetSales f
JOIN DimCustomer d
ON f.CustomerKey=d.CustomerKey
JOIN DimGeography g
ON d.GeographyKey=g.GeographyKey
GROUP BY G.EnglishCountryRegionName
ORDER BY Total_Customers DESC

--19 Which cities generate the highest revenue?

SELECT g.City,SUM(SalesAmount) Total_Sales
FROM FactInternetSales f
JOIN DimCustomer d
ON f.CustomerKey=d.CustomerKey
JOIN DimGeography g
ON d.GeographyKey=g.GeographyKey
GROUP BY g.city
ORDER BY Total_Sales DESC

--20 What is the avg revenue per customer?

SELECT SUM(SalesAmount)/COUNT(DISTINCT CustomerKey) AS Avg_revenue_per_customer
FROM FactInternetSales

                             --Sales Territory Analysis

--21 Which sales territory generates the highest revenue?

SELECT f.SalesTerritoryKey,d.SalesTerritoryRegion,d.SalesTerritoryCountry,d.SalesTerritoryGroup,SUM(f.SalesAmount) Total_Sales
FROM FactInternetSales f
JOIN DimSalesTerritory d
ON f.SalesTerritoryKey=d.SalesTerritoryKey
GROUP BY f.salesterritorykey,d.SalesTerritoryRegion,d.SalesTerritoryCountry,d.SalesTerritoryGroup
ORDER BY Total_Sales DESC

--22 Which region has the highest number of orders?

SELECT f.SalesTerritoryKey,d.SalesTerritoryRegion,COUNT(DISTINCT f.SalesOrderNumber) Total_Orders
FROM FactInternetSales f
JOIN DimSalesTerritory d
ON f.SalesTerritoryKey=d.SalesTerritoryKey
GROUP BY f.salesterritorykey,d.SalesTerritoryRegion
ORDER BY Total_Orders DESC

--23 What is the revenue contribution of each country?

SELECT d.SalesTerritoryCountry,ROUND(SUM(f.SalesAmount) *100/29358677.2207 ,2) Total_Sales
FROM FactInternetSales f
JOIN DimSalesTerritory d
ON f.SalesTerritoryKey=d.SalesTerritoryKey
group by d.SalesTerritoryCountry

--24 Which state has the highest sales?

SELECT g.StateProvinceName,SUM(SalesAmount) Total_Sales
FROM FactInternetSales f
JOIN DimCustomer d
ON f.CustomerKey=d.CustomerKey
JOIN DimGeography g
ON d.GeographyKey=g.GeographyKey
GROUP BY g.StateProvinceName
ORDER BY Total_Sales DESC
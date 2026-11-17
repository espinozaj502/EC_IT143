/*
===============================================================================
EC IT 143 - Week 3.4
AdventureWorks: Create Answers

NAME: Jefferson Espinoza
PURPOSE:
    Answer eight business and metadata questions using the AdventureWorks2022
    sample database. Each question is numbered and identifies its original
    author.

MODIFICATION LOG:
    Version     Date          Author                  Description
    1.0         2026-11-17    Jefferson Espinoza      Initial script with 8 answers.

RUNTIME:
    Read-only SELECT statements. Execution time depends on the SQL Server
    environment.

NOTES:
    Run this script in SQL Server Management Studio (SSMS).
    Make sure AdventureWorks2022 is restored and selected.
    Sales revenue in Question 5 is calculated with SubTotal (before tax and
    freight). TotalDue is also displayed for comparison.
===============================================================================
*/

USE AdventureWorks2022;
GO

SET NOCOUNT ON;
GO

/*=============================================================================
QUESTION 1 - BUSINESS USER: MARGINAL COMPLEXITY
Original author: Michael Otieno

Question:
Which ten products have the highest list prices in the Product table?

Answer:
Return the ten products with the highest ListPrice values.
=============================================================================*/

SELECT TOP (10)
    p.ProductID,
    p.Name AS ProductName,
    p.ProductNumber,
    p.ListPrice
FROM Production.Product AS p
ORDER BY
    p.ListPrice DESC,
    p.Name ASC;
GO


/*=============================================================================
QUESTION 2 - BUSINESS USER: MARGINAL COMPLEXITY
Original author: Michael Otieno

Question:
How many sales orders were placed during the year 2013 in the
SalesOrderHeader table?

Answer:
Count all sales orders with an OrderDate from January 1, 2013,
through December 31, 2013.
=============================================================================*/

SELECT
    COUNT(*) AS SalesOrdersPlacedIn2013
FROM Sales.SalesOrderHeader AS soh
WHERE
    soh.OrderDate >= '20130101'
    AND soh.OrderDate < '20140101';
GO


/*=============================================================================
QUESTION 3 - BUSINESS USER: MODERATE COMPLEXITY
Original author: Michael Otieno

Question:
Which product categories have the highest number of products?
Provide the total number of products in each category.

Answer:
Join ProductCategory, ProductSubcategory, and Product, then count
the products assigned to each category.
=============================================================================*/

SELECT
    pc.ProductCategoryID,
    pc.Name AS ProductCategory,
    COUNT(p.ProductID) AS TotalProducts
FROM Production.ProductCategory AS pc
INNER JOIN Production.ProductSubcategory AS psc
    ON pc.ProductCategoryID = psc.ProductCategoryID
INNER JOIN Production.Product AS p
    ON psc.ProductSubcategoryID = p.ProductSubcategoryID
GROUP BY
    pc.ProductCategoryID,
    pc.Name
ORDER BY
    TotalProducts DESC,
    pc.Name ASC;
GO


/*=============================================================================
QUESTION 4 - BUSINESS USER: MODERATE COMPLEXITY
Original author: Michael Otieno

Question:
Which five products had the highest total quantities ordered?
Include their product names and total quantities sold.

Answer:
Join SalesOrderDetail with Product, sum OrderQty for each product,
and return the five highest totals.
=============================================================================*/

SELECT TOP (5)
    p.ProductID,
    p.Name AS ProductName,
    SUM(sod.OrderQty) AS TotalQuantityOrdered
FROM Sales.SalesOrderDetail AS sod
INNER JOIN Production.Product AS p
    ON sod.ProductID = p.ProductID
GROUP BY
    p.ProductID,
    p.Name
ORDER BY
    TotalQuantityOrdered DESC,
    p.Name ASC;
GO


/*=============================================================================
QUESTION 5 - BUSINESS USER: INCREASED COMPLEXITY
Original author: Michael Otieno

Question:
Which sales territories generated the highest sales during 2013?
Provide the total sales revenue for each territory, ranked from highest
to lowest.

Answer:
Join SalesOrderHeader with SalesTerritory and summarize orders from 2013.
SubTotal is used as sales revenue before tax and freight. TotalDue is also
included to show the total amount due, including tax and freight.
=============================================================================*/

SELECT
    st.TerritoryID,
    st.Name AS TerritoryName,
    COUNT(soh.SalesOrderID) AS NumberOfOrders,
    SUM(soh.SubTotal) AS TotalSalesRevenueBeforeTaxAndFreight,
    SUM(soh.TotalDue) AS TotalAmountDueIncludingTaxAndFreight
FROM Sales.SalesOrderHeader AS soh
INNER JOIN Sales.SalesTerritory AS st
    ON soh.TerritoryID = st.TerritoryID
WHERE
    soh.OrderDate >= '20130101'
    AND soh.OrderDate < '20140101'
GROUP BY
    st.TerritoryID,
    st.Name
ORDER BY
    TotalSalesRevenueBeforeTaxAndFreight DESC,
    st.Name ASC;
GO


/*=============================================================================
QUESTION 6 - BUSINESS USER: INCREASED COMPLEXITY
Original author: Jefferson Espinoza (my W3.3 question)

Question:
The sales director wants to recognize the representative who generated
the highest sales amount. Which salesperson has the largest total sales
amount? Connect SalesOrderHeader with SalesPerson and Person, calculate
the total sales for each representative, and identify the highest result.

Answer:
Join SalesOrderHeader, SalesPerson, and Person. Rank representatives by
the sum of TotalDue. SubTotal is also displayed as sales before tax/freight.
Only sales orders assigned to a salesperson are included.
=============================================================================*/

SELECT TOP (1)
    sp.BusinessEntityID AS SalesPersonID,
    p.FirstName,
    p.MiddleName,
    p.LastName,
    COUNT(soh.SalesOrderID) AS NumberOfSalesOrders,
    SUM(soh.SubTotal) AS TotalSalesBeforeTaxAndFreight,
    SUM(soh.TotalDue) AS TotalSalesAmount
FROM Sales.SalesPerson AS sp
INNER JOIN Person.Person AS p
    ON sp.BusinessEntityID = p.BusinessEntityID
INNER JOIN Sales.SalesOrderHeader AS soh
    ON sp.BusinessEntityID = soh.SalesPersonID
GROUP BY
    sp.BusinessEntityID,
    p.FirstName,
    p.MiddleName,
    p.LastName
ORDER BY
    TotalSalesAmount DESC,
    sp.BusinessEntityID ASC;
GO


/*=============================================================================
QUESTION 7 - METADATA QUESTION
Original author: Beni-serge TIABATANTOU BOUBOTE

Question:
Using INFORMATION_SCHEMA.TABLES, how many user-defined tables exist
in the AdventureWorks2022 database?

Answer:
Count the objects identified as BASE TABLE in INFORMATION_SCHEMA.TABLES.
=============================================================================*/

SELECT
    COUNT(*) AS UserDefinedTableCount
FROM INFORMATION_SCHEMA.TABLES
WHERE
    TABLE_TYPE = 'BASE TABLE';
GO


/*=============================================================================
QUESTION 8 - METADATA QUESTION
Original author: Jefferson Espinoza (my W3.3 question)

Question:
What are the column names, data types, and nullability settings for
Sales.SalesOrderHeader, according to the INFORMATION_SCHEMA.COLUMNS view?

Answer:
Retrieve the column name, data type, nullability, and ordinal position
for each column in Sales.SalesOrderHeader.
=============================================================================*/

SELECT
    isc.ORDINAL_POSITION,
    isc.COLUMN_NAME,
    isc.DATA_TYPE,
    isc.IS_NULLABLE
FROM INFORMATION_SCHEMA.COLUMNS AS isc
WHERE
    isc.TABLE_SCHEMA = 'Sales'
    AND isc.TABLE_NAME = 'SalesOrderHeader'
ORDER BY
    isc.ORDINAL_POSITION;
GO

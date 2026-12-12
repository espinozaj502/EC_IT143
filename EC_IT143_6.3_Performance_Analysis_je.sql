/*
    EC IT 143 - Assignment 6.3: Performance Analysis
    File: EC_IT143_6.3_Performance_Analysis_je.sql
    Database: AdventureWorks2022

    Purpose:
      1. Review execution plans and missing-index recommendations.
      2. Test two character columns in two different tables.
      3. Create nonclustered indexes for the tested predicates.
      4. Re-run the queries and compare execution plans and I/O statistics.

    IMPORTANT:
      Run the sections in order. Before running the baseline queries, enable
      Include Actual Execution Plan in SSMS (Ctrl+M). Review the green Missing
      Index recommendation and use Missing Index Details. If SSMS recommends
      a different INCLUDE list, review it and adapt the CREATE INDEX statement
      below before creating the index.
*/

USE [AdventureWorks2022];
GO

SET NOCOUNT ON;
GO

/*==============================================================
  STEP 1 - Confirm database and inspect existing indexes
==============================================================*/
SELECT DB_NAME() AS CurrentDatabase;
GO

-- Check whether the two test columns already appear in an index.
SELECT
    OBJECT_SCHEMA_NAME(c.object_id) AS SchemaName,
    OBJECT_NAME(c.object_id) AS TableName,
    c.name AS ColumnName,
    COALESCE(i.name, '(No index on this column)') AS IndexName,
    CASE
        WHEN ic.is_included_column = 1 THEN 'INCLUDE column'
        WHEN ic.key_ordinal > 0 THEN CONCAT('Key column ', ic.key_ordinal)
        ELSE 'Not indexed'
    END AS IndexRole
FROM sys.columns AS c
LEFT JOIN sys.index_columns AS ic
    ON ic.object_id = c.object_id
   AND ic.column_id = c.column_id
LEFT JOIN sys.indexes AS i
    ON i.object_id = ic.object_id
   AND i.index_id = ic.index_id
WHERE
    (c.object_id = OBJECT_ID(N'Sales.SalesOrderDetail')
     AND c.name = N'CarrierTrackingNumber')
 OR (c.object_id = OBJECT_ID(N'Sales.SalesOrderHeader')
     AND c.name = N'CreditCardApprovalCode')
ORDER BY TableName, ColumnName, IndexName;
GO

SET STATISTICS IO ON;
SET STATISTICS TIME ON;
GO

/*==============================================================
  STEP 2 - BASELINE QUERY 1
  Table: Sales.SalesOrderDetail
  Character filter column: CarrierTrackingNumber
==============================================================*/
DECLARE @CarrierTrackingNumber NVARCHAR(25);

-- Select an existing value with low frequency so the test is selective.
SELECT TOP (1)
    @CarrierTrackingNumber = sod.CarrierTrackingNumber
FROM Sales.SalesOrderDetail AS sod
WHERE sod.CarrierTrackingNumber IS NOT NULL
GROUP BY sod.CarrierTrackingNumber
ORDER BY COUNT_BIG(*) ASC, sod.CarrierTrackingNumber ASC;

IF @CarrierTrackingNumber IS NULL
BEGIN
    THROW 51001, 'No non-NULL CarrierTrackingNumber value was found in Sales.SalesOrderDetail.', 1;
END;

SELECT
    sod.SalesOrderID,
    sod.SalesOrderDetailID,
    sod.ProductID,
    sod.OrderQty,
    sod.UnitPrice
FROM Sales.SalesOrderDetail AS sod
WHERE sod.CarrierTrackingNumber = @CarrierTrackingNumber
OPTION (RECOMPILE);
GO

/*==============================================================
  STEP 3 - BASELINE QUERY 2
  Table: Sales.SalesOrderHeader
  Character filter column: CreditCardApprovalCode
==============================================================*/
DECLARE @CreditCardApprovalCode NVARCHAR(15);

-- Select an existing value with low frequency so the test is selective.
SELECT TOP (1)
    @CreditCardApprovalCode = soh.CreditCardApprovalCode
FROM Sales.SalesOrderHeader AS soh
WHERE soh.CreditCardApprovalCode IS NOT NULL
GROUP BY soh.CreditCardApprovalCode
ORDER BY COUNT_BIG(*) ASC, soh.CreditCardApprovalCode ASC;

IF @CreditCardApprovalCode IS NULL
BEGIN
    THROW 51002, 'No non-NULL CreditCardApprovalCode value was found in Sales.SalesOrderHeader.', 1;
END;

SELECT
    soh.SalesOrderID,
    soh.OrderDate,
    soh.CustomerID,
    soh.TotalDue
FROM Sales.SalesOrderHeader AS soh
WHERE soh.CreditCardApprovalCode = @CreditCardApprovalCode
OPTION (RECOMPILE);
GO

/*==============================================================
  STEP 4 - OPTIONAL: Review missing-index DMV recommendations
  Run this section BEFORE creating the indexes.
==============================================================*/
SELECT TOP (20)
    DB_NAME(mid.database_id) AS DatabaseName,
    OBJECT_SCHEMA_NAME(mid.object_id, mid.database_id) AS SchemaName,
    OBJECT_NAME(mid.object_id, mid.database_id) AS TableName,
    mid.equality_columns AS EqualityColumns,
    mid.inequality_columns AS InequalityColumns,
    mid.included_columns AS IncludedColumns,
    CONVERT(DECIMAL(6,2), migs.avg_user_impact) AS AverageUserImpactPercent,
    migs.user_seeks AS UserSeeks,
    migs.user_scans AS UserScans
FROM sys.dm_db_missing_index_group_stats AS migs
INNER JOIN sys.dm_db_missing_index_groups AS mig
    ON migs.group_handle = mig.index_group_handle
INNER JOIN sys.dm_db_missing_index_details AS mid
    ON mig.index_handle = mid.index_handle
WHERE mid.database_id = DB_ID()
ORDER BY
    (migs.avg_total_user_cost * migs.avg_user_impact *
     (migs.user_seeks + migs.user_scans)) DESC;
GO

/*==============================================================
 STEP 5 - CREATE NONCLUSTERED INDEXES

 These indexes follow the missing-index recommendations
 obtained from the SQL Server execution plans.
==============================================================*/

-- Index for Query 1: CarrierTrackingNumber.
IF NOT EXISTS
(
    SELECT 1
    FROM sys.indexes
    WHERE object_id = OBJECT_ID(N'Sales.SalesOrderDetail')
      AND name = N'IX_SalesOrderDetail_CarrierTrackingNumber'
)
BEGIN
    CREATE NONCLUSTERED INDEX IX_SalesOrderDetail_CarrierTrackingNumber
    ON Sales.SalesOrderDetail (CarrierTrackingNumber);
END;
GO

-- Index for Query 2: CreditCardApprovalCode.
IF NOT EXISTS
(
    SELECT 1
    FROM sys.indexes
    WHERE object_id = OBJECT_ID(N'Sales.SalesOrderHeader')
      AND name = N'IX_SalesOrderHeader_CreditCardApprovalCode'
)
BEGIN
    CREATE NONCLUSTERED INDEX IX_SalesOrderHeader_CreditCardApprovalCode
    ON Sales.SalesOrderHeader (CreditCardApprovalCode);
END;
GO

/*==============================================================
  STEP 6 - RE-RUN QUERY 1 AFTER INDEX CREATION
==============================================================*/
DECLARE @CarrierTrackingNumber_After NVARCHAR(25);

SELECT TOP (1)
    @CarrierTrackingNumber_After = sod.CarrierTrackingNumber
FROM Sales.SalesOrderDetail AS sod
WHERE sod.CarrierTrackingNumber IS NOT NULL
GROUP BY sod.CarrierTrackingNumber
ORDER BY COUNT_BIG(*) ASC, sod.CarrierTrackingNumber ASC;

SELECT
    sod.SalesOrderID,
    sod.SalesOrderDetailID,
    sod.ProductID,
    sod.OrderQty,
    sod.UnitPrice
FROM Sales.SalesOrderDetail AS sod
WHERE sod.CarrierTrackingNumber = @CarrierTrackingNumber_After
OPTION (RECOMPILE);
GO

/*==============================================================
  STEP 7 - RE-RUN QUERY 2 AFTER INDEX CREATION
==============================================================*/
DECLARE @CreditCardApprovalCode_After NVARCHAR(15);

SELECT TOP (1)
    @CreditCardApprovalCode_After = soh.CreditCardApprovalCode
FROM Sales.SalesOrderHeader AS soh
WHERE soh.CreditCardApprovalCode IS NOT NULL
GROUP BY soh.CreditCardApprovalCode
ORDER BY COUNT_BIG(*) ASC, soh.CreditCardApprovalCode ASC;

SELECT
    soh.SalesOrderID,
    soh.OrderDate,
    soh.CustomerID,
    soh.TotalDue
FROM Sales.SalesOrderHeader AS soh
WHERE soh.CreditCardApprovalCode = @CreditCardApprovalCode_After
OPTION (RECOMPILE);
GO

SET STATISTICS IO OFF;
SET STATISTICS TIME OFF;
GO

/*==============================================================
 STEP 8 - VERIFY THAT THE INDEXES EXIST
==============================================================*/

SELECT
    OBJECT_SCHEMA_NAME(i.object_id) AS SchemaName,
    OBJECT_NAME(i.object_id) AS TableName,
    i.name AS IndexName,
    i.type_desc AS IndexType
FROM sys.indexes AS i
WHERE i.name IN
(
    N'IX_SalesOrderDetail_CarrierTrackingNumber',
    N'IX_SalesOrderHeader_CreditCardApprovalCode'
)
ORDER BY TableName, IndexName;
GO

/*
  Review the actual execution plans before and after index creation.
  Look for an Index Seek instead of a Table Scan or Index Scan where the
  optimizer considers the new index beneficial. Compare logical reads,
  CPU time, elapsed time, and estimated subtree cost in SSMS.

  Do not assume every missing-index suggestion must be created. Review
  existing indexes, overlap, storage, and the extra cost of maintaining
  indexes during INSERT, UPDATE, and DELETE operations.
*/

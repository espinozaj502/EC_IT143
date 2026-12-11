/*
***************************************************************************************************
NAME: EC_IT143_6.2_fwt_s3_je.sql
PURPOSE: Fun with Triggers - Step 3: Research and test a solution.

MODIFICATION LOG:
Ver     Date         Author                                  Description
-----   ----------   --------------------------------------  -------------------------------------
1.0     12/11/2026   Jefferson Stalin Espinoza Tomala   Created for EC IT143 assignment 6.2

RUNTIME:
SQL Server database EC_IT143_DA.

NOTES:
Research references for AFTER UPDATE triggers, GETDATE, and SUSER_NAME.
***************************************************************************************************
*/

USE [EC_IT143_DA];
GO

-- Research:
-- CREATE TRIGGER (Microsoft Learn):
-- https://learn.microsoft.com/en-us/sql/t-sql/statements/create-trigger-transact-sql?view=sql-server-ver16
--
-- GETDATE (Microsoft Learn):
-- https://learn.microsoft.com/en-us/sql/t-sql/functions/getdate-transact-sql?view=sql-server-ver16
--
-- SUSER_NAME (Microsoft Learn):
-- https://learn.microsoft.com/en-us/sql/t-sql/functions/suser-name-transact-sql?view=sql-server-ver16
--
-- Test the SQL Server date and login functions before creating the trigger.
SELECT
    GETDATE() AS CurrentDateTime,
    SUSER_NAME() AS CurrentServerUser;
GO

-- Check the columns used by the trigger example.
SELECT
    COLUMN_NAME,
    DATA_TYPE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = N'dbo'
  AND TABLE_NAME = N't_hello_world'
ORDER BY ORDINAL_POSITION;
GO

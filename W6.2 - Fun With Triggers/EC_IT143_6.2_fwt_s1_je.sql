/*
***************************************************************************************************
NAME: EC_IT143_6.2_fwt_s1_je.sql
PURPOSE: Fun with Triggers - Step 1: Ask the first question and prepare the date column.

MODIFICATION LOG:
Ver     Date         Author                                  Description
-----   ----------   --------------------------------------  -------------------------------------
1.0     12/11/2026   Jefferson Stalin Espinoza Tomala   Created for EC IT143 assignment 6.2

RUNTIME:
SQL Server database EC_IT143_DA.

NOTES:
Uses the professor's example table dbo.t_hello_world. Creates the sample table only if it does not exist.
***************************************************************************************************
*/

USE [EC_IT143_DA];
GO

-- Q1: How can I keep track of when a record was last modified?
-- A1: A DEFAULT value can save the date when a row is first inserted.
--     It does not automatically change when an existing row is updated.

-- Create the example table only if it does not already exist.
IF OBJECT_ID(N'dbo.t_hello_world', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.t_hello_world
    (
        my_message VARCHAR(25) NOT NULL
            CONSTRAINT PK_t_hello_world PRIMARY KEY,
        current_date_time DATETIME NOT NULL
            CONSTRAINT DF_t_hello_world_current_date_time DEFAULT (GETDATE())
    );
END;
GO

-- Add current_date_time if the table already existed without this column.
IF COL_LENGTH(N'dbo.t_hello_world', N'current_date_time') IS NULL
BEGIN
    ALTER TABLE dbo.t_hello_world
    ADD current_date_time DATETIME NULL;
END;
GO

-- Add the last-modified date column if it is missing.
IF COL_LENGTH(N'dbo.t_hello_world', N'last_modified_date') IS NULL
BEGIN
    ALTER TABLE dbo.t_hello_world
    ADD last_modified_date DATETIME NULL;
END;
GO

-- Add a DEFAULT constraint if the column does not already have one.
IF NOT EXISTS
(
    SELECT 1
    FROM sys.default_constraints AS dc
    INNER JOIN sys.columns AS c
        ON c.object_id = dc.parent_object_id
       AND c.column_id = dc.parent_column_id
    WHERE dc.parent_object_id = OBJECT_ID(N'dbo.t_hello_world')
      AND c.name = N'last_modified_date'
)
BEGIN
    ALTER TABLE dbo.t_hello_world
    ADD CONSTRAINT DF_t_hello_world_last_modified_date
        DEFAULT (GETDATE()) FOR last_modified_date;
END;
GO

-- Review the table and its audit-date values.
SELECT
    my_message,
    current_date_time,
    last_modified_date
FROM dbo.t_hello_world
ORDER BY my_message;
GO

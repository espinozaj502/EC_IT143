/*
***************************************************************************************************
NAME: EC_IT143_6.2_fwt_s5_je.sql
PURPOSE: Fun with Triggers - Step 5: Test the trigger results.

MODIFICATION LOG:
Ver     Date         Author                                  Description
-----   ----------   --------------------------------------  -------------------------------------
1.0     12/11/2026   Jefferson Stalin Espinoza Tomala   Created for EC IT143 assignment 6.2

RUNTIME:
SQL Server database EC_IT143_DA.

NOTES:
Inserts test rows and updates one row to verify last_modified_date.
***************************************************************************************************
*/

USE [EC_IT143_DA];
GO

-- Q3: Did the AFTER UPDATE trigger work?
-- A3: Let's test it by inserting two rows and updating one of them.

-- Remove only the test rows so this script can be run more than once.
DELETE FROM dbo.t_hello_world
WHERE my_message IN ('Hello World2', 'Hello World3', 'Hello World4');
GO

-- Load test rows.
INSERT INTO dbo.t_hello_world (my_message, current_date_time)
VALUES
    ('Hello World2', GETDATE()),
    ('Hello World3', GETDATE());
GO

-- Review the initial values. The DEFAULT constraint supplies the date on INSERT.
SELECT
    my_message,
    current_date_time,
    last_modified_date
FROM dbo.t_hello_world
WHERE my_message IN ('Hello World2', 'Hello World3')
ORDER BY my_message;
GO

-- Wait briefly so the updated date is easy to distinguish.
WAITFOR DELAY '00:00:01';

-- Update one row. The AFTER UPDATE trigger should refresh last_modified_date.
UPDATE dbo.t_hello_world
SET my_message = 'Hello World4'
WHERE my_message = 'Hello World3';
GO

-- Review the result after the UPDATE.
SELECT
    my_message,
    current_date_time,
    last_modified_date
FROM dbo.t_hello_world
WHERE my_message IN ('Hello World2', 'Hello World4')
ORDER BY my_message;
GO

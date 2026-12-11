/*
***************************************************************************************************
NAME: EC_IT143_6.2_fwt_s2_je.sql
PURPOSE: Fun with Triggers - Step 2: Begin creating an answer.

MODIFICATION LOG:
Ver     Date         Author                                  Description
-----   ----------   --------------------------------------  -------------------------------------
1.0     12/11/2026   Jefferson Stalin Espinoza Tomala   Created for EC IT143 assignment 6.2

RUNTIME:
SQL Server database EC_IT143_DA.

NOTES:
Explains why a DEFAULT constraint is not enough for updates.
***************************************************************************************************
*/

USE [EC_IT143_DA];
GO

CREATE OR ALTER TRIGGER dbo.trg_t_hello_world_last_modified
ON dbo.t_hello_world
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    IF TRIGGER_NESTLEVEL() > 1
        RETURN;

    UPDATE target
    SET last_modified_date = GETDATE()
    FROM dbo.t_hello_world AS target
    INNER JOIN inserted AS i
        ON target.my_message = i.my_message;
END;
GO

-- Q2: How can I keep track of when a record is last modified
--     after an UPDATE?
--
-- A2: A DEFAULT constraint only supplies a value when a row is inserted.
--     It does not refresh the value when a row is updated.
--
-- Proposed solution:
-- 1. Create an AFTER UPDATE trigger.
-- 2. Use the inserted logical table to identify the updated rows.
-- 3. Set last_modified_date to GETDATE() for those rows.
--
-- Next logical step:
-- Research and test the AFTER UPDATE trigger syntax.

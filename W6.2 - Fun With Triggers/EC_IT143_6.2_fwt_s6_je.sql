/*
***************************************************************************************************
NAME: EC_IT143_6.2_fwt_s6_je.sql
PURPOSE: Fun with Triggers - Step 6: Ask the next question and track the user.

MODIFICATION LOG:
Ver     Date         Author                                  Description
-----   ----------   --------------------------------------  -------------------------------------
1.0     12/11/2026   Jefferson Stalin Espinoza Tomala   Created for EC IT143 assignment 6.2

RUNTIME:
SQL Server database EC_IT143_DA.

NOTES:
Adds last_modified_by with a DEFAULT for INSERT and extends the trigger to refresh both audit fields on UPDATE.
***************************************************************************************************
*/

USE [EC_IT143_DA];
GO

-- Q4: How can I keep track of who last modified a record?
-- A4: SUSER_NAME() returns the current SQL Server login.
--     A DEFAULT value records the login for a new row (INSERT).
--
-- Important:
-- A DEFAULT constraint does not refresh last_modified_by during UPDATE.
-- The AFTER UPDATE trigger must update both last_modified_date and last_modified_by.

-- Add the user column if it is missing.
IF COL_LENGTH(N'dbo.t_hello_world', N'last_modified_by') IS NULL
BEGIN
    ALTER TABLE dbo.t_hello_world
    ADD last_modified_by VARCHAR(50) NULL;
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
      AND c.name = N'last_modified_by'
)
BEGIN
    ALTER TABLE dbo.t_hello_world
    ADD CONSTRAINT DF_t_hello_world_last_modified_by
        DEFAULT (SUSER_NAME()) FOR last_modified_by;
END;
GO

-- Update the trigger so it records BOTH the date and the SQL Server user.
CREATE OR ALTER TRIGGER dbo.trg_hello_world_last_mod
ON dbo.t_hello_world
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    -- Avoid responding to the trigger's own audit-column update.
    IF UPDATE(my_message) OR UPDATE(current_date_time)
    BEGIN
        UPDATE target
        SET
            last_modified_date = GETDATE(),
            last_modified_by = SUSER_NAME()
        FROM dbo.t_hello_world AS target
        INNER JOIN inserted AS i
            ON target.my_message = i.my_message;
    END;
END;
GO

-- Test both audit values with a new update.
DELETE FROM dbo.t_hello_world
WHERE my_message IN ('Hello World2', 'Hello World3', 'Hello World4', 'Hello World5');
GO

INSERT INTO dbo.t_hello_world (my_message, current_date_time)
VALUES
    ('Hello World2', GETDATE()),
    ('Hello World3', GETDATE());
GO

-- The DEFAULT constraint should record the current login on INSERT.
SELECT
    my_message,
    last_modified_by,
    last_modified_date,
    SUSER_NAME() AS CurrentServerUser
FROM dbo.t_hello_world
WHERE my_message IN ('Hello World2', 'Hello World3')
ORDER BY my_message;
GO

WAITFOR DELAY '00:00:01';

-- The trigger should refresh both audit fields on UPDATE.
UPDATE dbo.t_hello_world
SET my_message = 'Hello World5'
WHERE my_message = 'Hello World3';
GO

SELECT
    my_message,
    last_modified_by,
    last_modified_date,
    SUSER_NAME() AS CurrentServerUser
FROM dbo.t_hello_world
WHERE my_message IN ('Hello World2', 'Hello World5')
ORDER BY my_message;
GO

-- Next question:
-- How can I keep a complete history of all changes, instead of only the last change?
SELECT
    N'Next question: How can I keep a complete history of all changes?' AS NextQuestion;
GO

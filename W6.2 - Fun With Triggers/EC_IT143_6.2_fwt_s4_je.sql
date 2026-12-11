/*
***************************************************************************************************
NAME: EC_IT143_6.2_fwt_s4_je.sql
PURPOSE: Fun with Triggers - Step 4: Create an AFTER UPDATE trigger.

MODIFICATION LOG:
Ver     Date         Author                                  Description
-----   ----------   --------------------------------------  -------------------------------------
1.0     12/11/2026   Jefferson Stalin Espinoza Tomala   Created for EC IT143 assignment 6.2

RUNTIME:
SQL Server database EC_IT143_DA.

NOTES:
Creates the professor's AFTER UPDATE example. This first version updates the modification date.
***************************************************************************************************
*/

USE [EC_IT143_DA];
GO

-- Create or update the AFTER UPDATE trigger.
CREATE OR ALTER TRIGGER dbo.trg_hello_world_last_mod
ON dbo.t_hello_world
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    -- Do not respond to the trigger's own update of the audit column.
    -- Respond only when the message or its current date/time is updated.
    IF UPDATE(my_message) OR UPDATE(current_date_time)
    BEGIN
        UPDATE target
        SET last_modified_date = GETDATE()
        FROM dbo.t_hello_world AS target
        INNER JOIN inserted AS i
            ON target.my_message = i.my_message;
    END;
END;
GO

-- Confirm that the trigger exists and is enabled.
SELECT
    name AS TriggerName,
    is_disabled
FROM sys.triggers
WHERE name = N'trg_hello_world_last_mod';
GO

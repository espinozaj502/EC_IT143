
USE [EC_IT143_DA];
GO

/*
NAME: EC_IT143_W4.2_hello_world_s7_je
PURPOSE: Create a stored procedure to load the Hello World table.

MODIFICATION LOG:
Version   Date         Author   Description
1.0       11/20/2026   JE       Created for EC IT143 W4.2.

RUNTIME:
N/A - Creates or updates a stored procedure.

NOTES:
This procedure loads data from dbo.v_hello_world_load
into dbo.t_hello_world.
*/

-- STEP 7: Create the stored procedure

CREATE OR ALTER PROCEDURE dbo.usp_load_hello_world
AS
BEGIN
    SET NOCOUNT ON;

    -- Remove existing records
    TRUNCATE TABLE dbo.t_hello_world;

    -- Load records from the source view
    INSERT INTO dbo.t_hello_world
    (
        my_message,
        current_date_time
    )
    SELECT
        v.my_message,
        v.current_date_time
    FROM dbo.v_hello_world_load AS v;

END;
GO

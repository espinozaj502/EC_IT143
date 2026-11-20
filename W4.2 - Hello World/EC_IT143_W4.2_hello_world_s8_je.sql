
USE [EC_IT143_DA];
GO

/*
NAME: EC_IT143_W4.2_hello_world_s8_je
PURPOSE: Execute the Hello World stored procedure.

MODIFICATION LOG:
Version   Date         Author   Description
1.0       11/20/2026   JE       Created for EC IT143 W4.2.

RUNTIME:
Executes the stored procedure to load the table.

NOTES:
This script calls dbo.usp_load_hello_world
and verifies the data loaded into dbo.t_hello_world.
*/

-- STEP 8: Call the stored procedure

EXEC dbo.usp_load_hello_world;
GO

-- Verify the loaded data
SELECT *
FROM dbo.t_hello_world;
GO
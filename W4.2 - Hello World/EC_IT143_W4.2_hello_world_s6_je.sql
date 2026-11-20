
USE [EC_IT143_DA];
GO

/*
NAME: EC_IT143_W4.2_hello_world_s6_je
PURPOSE: Load the Hello World table from the source view.
*/

-- STEP 6: Load the table from the view

-- Remove existing records
TRUNCATE TABLE dbo.t_hello_world;
GO

-- Insert data from the source view
INSERT INTO dbo.t_hello_world
(
    my_message,
    current_date_time
)
SELECT
    v.my_message,
    v.current_date_time
FROM dbo.v_hello_world_load AS v;
GO

-- Verify the loaded data
SELECT *
FROM dbo.t_hello_world;
GO

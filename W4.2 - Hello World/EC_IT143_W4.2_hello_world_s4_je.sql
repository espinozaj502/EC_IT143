USE [EC_IT143_DA];
GO

CREATE OR ALTER VIEW dbo.v_hello_world_load
AS
/*
****************************************************************************************************
NAME: dbo.v_hello_world_load
PURPOSE: Create the Hello World - Load view.

MODIFICATION LOG:
Ver    Date         Author    Description
1.0    11/19/2026   JE        Created this script for EC IT143 - W4.2.

RUNTIME:
N/A - creates or updates a database view.

NOTES:
This view returns a greeting and the current date/time. It is the source for dbo.t_hello_world.
****************************************************************************************************
*/

-- Q1: What is the current date and time?
-- A1: The view asks SQL Server to return a greeting and the current date and time.
SELECT
    'Hello World' AS my_message,
    GETDATE() AS current_date_time;
GO

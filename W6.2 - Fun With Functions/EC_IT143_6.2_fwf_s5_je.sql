/*
********************************************************************************
NAME: EC_IT143_6.2_fwf_s5_je.sql
PURPOSE: Fun with Functions - Step 5: Create a scalar function
         to extract the first name from ContactName.

MODIFICATION LOG:
Ver     Date        Author
1.0     12/11/2026  Jefferson Stalin Espinoza Tomala
        Created for EC IT143 assignment 6.2.

RUNTIME:
SQL Server database EC_IT143_DA.

NOTES:
Uses dbo.t_w3_schools_customers and the ContactName column.
The function removes extra spaces and returns the first name.
********************************************************************************
*/

USE [EC_IT143_DA];
GO

CREATE OR ALTER FUNCTION dbo.ufn_GetFirstName
(
    @ContactName NVARCHAR(200)
)
RETURNS NVARCHAR(200)
AS
BEGIN

    DECLARE @CleanName NVARCHAR(200);

    -- Remove spaces at the beginning and end.
    SET @CleanName = NULLIF(
        LTRIM(RTRIM(@ContactName)),
        N''
    );

    -- Return the first name.
    RETURN
        CASE
            WHEN @CleanName IS NULL THEN NULL
            ELSE LEFT(
                @CleanName,
                CHARINDEX(N' ', @CleanName + N' ') - 1
            )
        END;

END;
GO
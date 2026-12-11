/*
***************************************************************************************************
NAME: EC_IT143_6.2_fwf_ln_s5_je.sql
PURPOSE: Repeat the process - Step 5: Create a scalar function for the last name.

MODIFICATION LOG:
Ver     Date         Author                                  Description
-----   ----------   --------------------------------------  -------------------------------------
1.0     12/10/2026   Jefferson Stalin Espinoza Tomala   Created for EC IT143 assignment 6.2

RUNTIME:
Depends on SQL Server database EC_IT143_DA.

NOTES:
Table used: dbo.t_w3_schools_customers. Column used: ContactName.
***************************************************************************************************
*/

USE [EC_IT143_DA];
GO

-- Create a reusable scalar function for the last name.
-- For names with more than two words, this returns the final word.
CREATE OR ALTER FUNCTION dbo.ufn_GetLastName
(
    @ContactName NVARCHAR(200)
)
RETURNS NVARCHAR(200)
AS
BEGIN
    DECLARE @CleanName NVARCHAR(200);
    DECLARE @LastWordLength INT;

    SET @CleanName = NULLIF(
        LTRIM(RTRIM(@ContactName)),
        N''
    );

    IF @CleanName IS NULL
        RETURN NULL;

    SET @LastWordLength =
        CHARINDEX(N' ', REVERSE(@CleanName) + N' ') - 1;

    RETURN RIGHT(@CleanName, @LastWordLength);
END;
GO

-- Test the scalar function.
SELECT
    CustomerID,
    ContactName,
    dbo.ufn_GetLastName(ContactName) AS LastName_Function
FROM dbo.t_w3_schools_customers
ORDER BY CustomerID;

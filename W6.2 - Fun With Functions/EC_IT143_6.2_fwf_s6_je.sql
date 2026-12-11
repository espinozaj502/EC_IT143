/*
***************************************************************************************************
NAME: EC_IT143_6.2_fwf_s6_je.sql
PURPOSE: Fun with Functions - Step 6: Compare the ad hoc result with the function.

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

-- Compare the ad hoc expression with the scalar function.
-- Both results should be identical.

;WITH CleanContacts AS
(
    SELECT
        CustomerID,
        ContactName,
        NULLIF(
            LTRIM(RTRIM(CONVERT(NVARCHAR(200), ContactName))),
            N''
        ) AS CleanName
    FROM dbo.t_w3_schools_customers
)
SELECT
    CustomerID,
    ContactName,
    CASE
        WHEN CleanName IS NULL THEN NULL
        ELSE LEFT(
            CleanName,
            CHARINDEX(N' ', CleanName + N' ') - 1
        )
    END AS FirstName_AdHoc,
    dbo.ufn_GetFirstName(ContactName) AS FirstName_Function
FROM CleanContacts
ORDER BY CustomerID;

/*
***************************************************************************************************
NAME: EC_IT143_6.2_fwf_ln_s6_je.sql
PURPOSE: Repeat the process - Step 6: Compare the ad hoc result with the function.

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

-- Compare the ad hoc expression with the last-name scalar function.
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
        ELSE RIGHT(
            CleanName,
            CHARINDEX(N' ', REVERSE(CleanName) + N' ') - 1
        )
    END AS LastName_AdHoc,
    dbo.ufn_GetLastName(ContactName) AS LastName_Function
FROM CleanContacts
ORDER BY CustomerID;

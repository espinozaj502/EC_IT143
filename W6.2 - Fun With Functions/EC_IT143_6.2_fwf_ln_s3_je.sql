/*
***************************************************************************************************
NAME: EC_IT143_6.2_fwf_ln_s3_je.sql
PURPOSE: Repeat the process - Step 3: Test an ad hoc last-name query.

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

-- Ad hoc query: extract the last word without using a function.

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
    END AS LastName_AdHoc
FROM CleanContacts
ORDER BY CustomerID;

/*
***************************************************************************************************
NAME: EC_IT143_6.2_fwf_ln_s7_je.sql
PURPOSE: Repeat the process - Step 7: Verify that there are zero mismatches.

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

-- Expected result: ZERO ROWS.
-- Any returned row means the ad hoc expression and the function disagree.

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
),
AdHocResults AS
(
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
)
SELECT
    CustomerID,
    ContactName,
    LastName_AdHoc,
    dbo.ufn_GetLastName(ContactName) AS LastName_Function
FROM AdHocResults
WHERE ISNULL(LastName_AdHoc, N'')
   <> ISNULL(dbo.ufn_GetLastName(ContactName), N'');

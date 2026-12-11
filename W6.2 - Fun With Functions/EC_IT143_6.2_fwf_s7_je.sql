/*
***************************************************************************************************
NAME: EC_IT143_6.2_fwf_s7_je.sql
PURPOSE: Fun with Functions - Step 7: Verify that there are zero mismatches.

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
            ELSE LEFT(
                CleanName,
                CHARINDEX(N' ', CleanName + N' ') - 1
            )
        END AS FirstName_AdHoc
    FROM CleanContacts
)
SELECT
    CustomerID,
    ContactName,
    FirstName_AdHoc,
    dbo.ufn_GetFirstName(ContactName) AS FirstName_Function
FROM AdHocResults
WHERE ISNULL(FirstName_AdHoc, N'')
   <> ISNULL(dbo.ufn_GetFirstName(ContactName), N'');

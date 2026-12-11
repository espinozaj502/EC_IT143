/*
***************************************************************************************************
NAME: EC_IT143_6.2_fwf_s4_je.sql
PURPOSE: Fun with Functions - Step 4: Research and test the first-name solution.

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

-- Research and test:
-- LTRIM/RTRIM remove spaces at the beginning and end.
-- CHARINDEX locates the first space.
-- LEFT returns characters from the left side of a string.
--
-- Microsoft references:
-- https://learn.microsoft.com/en-us/sql/t-sql/functions/charindex-transact-sql
-- https://learn.microsoft.com/en-us/sql/t-sql/functions/left-transact-sql
-- https://learn.microsoft.com/en-us/sql/t-sql/functions/ltrim-transact-sql
-- https://learn.microsoft.com/en-us/sql/t-sql/statements/create-function-transact-sql
--
-- Test with normal, multi-part, single-word, blank, and NULL values.

DECLARE @Samples TABLE
(
    ContactName NVARCHAR(200)
);

INSERT INTO @Samples (ContactName)
VALUES
    (N'Maria Anders'),
    (N'Miguel Angel Paolino'),
    (N'Zbyszek'),
    (N'   '),
    (NULL);

;WITH CleanSamples AS
(
    SELECT
        ContactName,
        NULLIF(LTRIM(RTRIM(ContactName)), N'') AS CleanName
    FROM @Samples
)
SELECT
    ContactName,
    CASE
        WHEN CleanName IS NULL THEN NULL
        ELSE LEFT(
            CleanName,
            CHARINDEX(N' ', CleanName + N' ') - 1
        )
    END AS FirstName_AdHoc
FROM CleanSamples;

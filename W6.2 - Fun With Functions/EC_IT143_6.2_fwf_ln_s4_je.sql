/*
***************************************************************************************************
NAME: EC_IT143_6.2_fwf_ln_s4_je.sql
PURPOSE: Repeat the process - Step 4: Research and test the last-name solution.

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
-- REVERSE reads a string from right to left.
-- CHARINDEX locates the first space after reversing the string.
-- RIGHT returns the final word from the original string.
--
-- Microsoft references:
-- https://learn.microsoft.com/en-us/sql/t-sql/functions/reverse-transact-sql
-- https://learn.microsoft.com/en-us/sql/t-sql/functions/charindex-transact-sql
-- https://learn.microsoft.com/en-us/sql/t-sql/functions/right-transact-sql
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
        ELSE RIGHT(
            CleanName,
            CHARINDEX(N' ', REVERSE(CleanName) + N' ') - 1
        )
    END AS LastName_AdHoc
FROM CleanSamples;

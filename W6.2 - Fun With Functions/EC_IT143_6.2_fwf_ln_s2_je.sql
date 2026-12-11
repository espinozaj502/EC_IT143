/*
***************************************************************************************************
NAME: EC_IT143_6.2_fwf_ln_s2_je.sql
PURPOSE: Repeat the process - Step 2: Develop an answer for the last-name question.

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

-- Current understanding:
-- ContactName may contain two or more words.
-- The last name is treated as the final word in the field.
--
-- Proposed answer:
-- 1. Remove extra spaces with LTRIM and RTRIM.
-- 2. Use REVERSE to read the string from right to left.
-- 3. Use CHARINDEX to find the first space from the right.
-- 4. Use RIGHT to return the final word.
--
-- Next logical step:
-- Test the expression in an ad hoc SELECT query.

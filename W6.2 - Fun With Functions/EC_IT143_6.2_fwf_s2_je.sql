/*
***************************************************************************************************
NAME: EC_IT143_6.2_fwf_s2_je.sql
PURPOSE: Fun with Functions - Step 2: Develop an answer for the first-name question.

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
-- ContactName stores the contact's name in one text field.
-- I must remove extra spaces before extracting the first word.
--
-- Proposed answer:
-- 1. Use LTRIM and RTRIM to remove spaces at the beginning and end.
-- 2. Use CHARINDEX to locate the first space.
-- 3. Use LEFT to return the characters before that space.
--
-- Next logical step:
-- Test this expression in an ad hoc SELECT query.

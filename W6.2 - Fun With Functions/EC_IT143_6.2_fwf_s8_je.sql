/*
***************************************************************************************************
NAME: EC_IT143_6.2_fwf_s8_je.sql
PURPOSE: Fun with Functions - Step 8: Ask the next question about the last name.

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

-- Next question:
-- How can I extract the last name from ContactName?
--
-- I will repeat the same process in the files with the _fwf_ln_ prefix.
-- The last-name solution will use REVERSE, CHARINDEX, and RIGHT.
SELECT
    N'Next question: How can I extract the last name from ContactName?' AS NextQuestion;

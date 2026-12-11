/*
***************************************************************************************************
NAME: EC_IT143_6.2_fwf_ln_s8_je.sql
PURPOSE: Repeat the process - Step 8: Ask the next question.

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
-- How can I handle hyphenated or compound surnames consistently?
-- This function currently returns the final word in ContactName.
SELECT
    N'Next question: How can I handle compound or hyphenated surnames consistently?' AS NextQuestion;

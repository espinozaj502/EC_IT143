/*
***************************************************************************************************
NAME: EC_IT143_6.2_fwf_s1_je.sql
PURPOSE: Fun with Functions - Step 1: Ask the first-name question.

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

-- Q1: How can I extract the first name from ContactName
--     in dbo.t_w3_schools_customers?
--
-- A1: I need to return the text before the first space.
--     I will test the logic with an ad hoc SELECT statement.

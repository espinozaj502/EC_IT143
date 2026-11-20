USE [EC_IT143_DA];
GO

CREATE OR ALTER VIEW dbo.v_simpsons_transactions_by_card_member
AS
/*
****************************************************************************************************
NAME: dbo.v_simpsons_transactions_by_card_member
PURPOSE: Create a view that counts Planet Express transactions for each card member.

MODIFICATION LOG:
Ver    Date         Author    Description
1.0    11/19/2026   JE        Created this script for EC IT143 - W4.2.

RUNTIME:
N/A - creates or updates a database view.

NOTES:
The view reads the Planet_Express table in the Simpsons database and groups transactions by Card_Member. NULL card-member values, if present, remain a group. The view is stored in EC_IT143_DA.
****************************************************************************************************
*/

-- Q1: How many transactions are recorded for each card member?
-- A1: The view counts the transaction rows for each Card_Member.
SELECT
    pe.Card_Member AS card_member,
    COUNT_BIG(*) AS transaction_count
FROM [Simpsons].[dbo].[Planet_Express] AS pe
GROUP BY
    pe.Card_Member;
GO

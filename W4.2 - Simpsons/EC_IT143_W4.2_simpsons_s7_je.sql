USE [EC_IT143_DA];
GO

CREATE OR ALTER PROCEDURE dbo.usp_simpsons_transactions_by_card_member_load
AS
/*
****************************************************************************************************
NAME: dbo.usp_simpsons_transactions_by_card_member_load
PURPOSE: Create the Simpsons transactions-by-card-member load stored procedure.

MODIFICATION LOG:
Ver    Date         Author    Description
1.0    11/19/2026   JE        Created this script for EC IT143 - W4.2.

RUNTIME:
Depends on the source Simpsons table and table size.

NOTES:
This procedure refreshes dbo.t_simpsons_transactions_by_card_member from dbo.v_simpsons_transactions_by_card_member and displays the results. It is stored in EC_IT143_DA.
****************************************************************************************************
*/

-- Q1: How many transactions are recorded for each card member?
-- A1: The procedure reloads the transaction-count summary from the view.
BEGIN
    SET NOCOUNT ON;

    -- 1) Reload data.
    TRUNCATE TABLE dbo.t_simpsons_transactions_by_card_member;

    INSERT INTO dbo.t_simpsons_transactions_by_card_member
    (
        card_member,
        transaction_count
    )
    SELECT
        v.card_member,
        v.transaction_count
    FROM dbo.v_simpsons_transactions_by_card_member AS v;

    -- 2) Review results.
    SELECT t.*
    FROM dbo.t_simpsons_transactions_by_card_member AS t
    ORDER BY t.card_member;
END;
GO

USE [EC_IT143_DA];
GO

-- Create the destination table from the view using SELECT INTO.
DROP TABLE IF EXISTS dbo.t_simpsons_transactions_by_card_member;
GO

SELECT
    v.card_member,
    v.transaction_count
INTO dbo.t_simpsons_transactions_by_card_member
FROM dbo.v_simpsons_transactions_by_card_member AS v;
GO

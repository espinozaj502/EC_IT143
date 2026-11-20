USE [EC_IT143_DA];
GO

-- 1) Reload data from the view.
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
GO

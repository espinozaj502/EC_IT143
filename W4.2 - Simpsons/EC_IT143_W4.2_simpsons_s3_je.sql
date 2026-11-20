USE [EC_IT143_DA];
GO

-- Q: How many transactions are recorded for each card member?
-- A: Count the Planet_Express records for each card member.

SELECT
    pe.Card_Member AS card_member,
    COUNT_BIG(*) AS transaction_count
FROM [Simpsons].[dbo].[Planet_Express] AS pe
GROUP BY
    pe.Card_Member
ORDER BY
    pe.Card_Member;
GO

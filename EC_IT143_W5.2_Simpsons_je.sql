/*
********************************************************************************
NAME:       EC_IT143_W5.2_Simpsons_JSET.sql
PURPOSE:    Answer four questions for the Simpsons community dataset.
AUTHOR:     Jefferson Stalin Espinoza Tomala

MODIFICATION LOG:
Ver.    Date         Author                                  Description
1.0     2026-11-24   Jefferson Stalin Espinoza Tomala       Initial version.

RUNTIME:
To be measured when executed in SQL Server Management Studio (SSMS).

NOTES:
This script uses the Simpsons database and the dbo tables:
Family_Data, FBS_Viza_Costmo, and Planet_Express.
Names are matched after trimming spaces and converting to uppercase.
Each question is documented with its original author.
********************************************************************************
*/

USE [Simpsons];
GO

SET NOCOUNT ON;
GO

/*==============================================================================
Q1. Which family members have the highest total spending in each transaction
    category, based on the Planet_Express table?
Original author: Michael Otieno
==============================================================================*/

;WITH CategorySpending AS
(
    SELECT
        LTRIM(RTRIM(Card_Member)) AS family_member,
        COALESCE(
            NULLIF(LTRIM(RTRIM(Category)), ''),
            'Uncategorized'
        ) AS transaction_category,
        SUM(TRY_CONVERT(decimal(18,2), Amount)) AS total_spending,
        COUNT(*) AS transaction_count
    FROM dbo.Planet_Express
    WHERE Card_Member IS NOT NULL
      AND TRY_CONVERT(decimal(18,2), Amount) IS NOT NULL
    GROUP BY
        LTRIM(RTRIM(Card_Member)),
        COALESCE(
            NULLIF(LTRIM(RTRIM(Category)), ''),
            'Uncategorized'
        )
),
RankedSpending AS
(
    SELECT
        family_member,
        transaction_category,
        total_spending,
        transaction_count,
        DENSE_RANK() OVER
        (
            PARTITION BY transaction_category
            ORDER BY total_spending DESC
        ) AS spending_rank
    FROM CategorySpending
)
SELECT
    family_member,
    transaction_category,
    total_spending,
    transaction_count
FROM RankedSpending
WHERE spending_rank = 1
ORDER BY
    transaction_category,
    family_member;
GO

/*==============================================================================
Q2. How do the recorded debit and credit totals for each family member vary
    by month?
Original author: Jefferson Stalin Espinoza Tomala
==============================================================================*/

;WITH FamilyMembers AS
(
    SELECT
        UPPER(LTRIM(RTRIM(Name))) AS member_key,
        MIN(LTRIM(RTRIM(Name))) AS family_member
    FROM dbo.Family_Data
    WHERE Name IS NOT NULL
    GROUP BY UPPER(LTRIM(RTRIM(Name)))
)
SELECT
    fm.family_member,
    DATEFROMPARTS
    (
        YEAR(d.transaction_date),
        MONTH(d.transaction_date),
        1
    ) AS transaction_month,
    SUM(COALESCE(TRY_CONVERT(decimal(18,2), tx.Debit), 0))
        AS total_debit,
    SUM(COALESCE(TRY_CONVERT(decimal(18,2), tx.Credit), 0))
        AS total_credit,
    COUNT(*) AS transaction_count
FROM dbo.FBS_Viza_Costmo AS tx
INNER JOIN FamilyMembers AS fm
    ON fm.member_key = UPPER(LTRIM(RTRIM(tx.Member_Name)))
CROSS APPLY
(
    SELECT TRY_CONVERT(date, tx.[Date]) AS transaction_date
) AS d
WHERE d.transaction_date IS NOT NULL
GROUP BY
    fm.family_member,
    DATEFROMPARTS
    (
        YEAR(d.transaction_date),
        MONTH(d.transaction_date),
        1
    )
ORDER BY
    transaction_month,
    fm.family_member;
GO

/*==============================================================================
Q3. Which transaction statuses account for the largest total debit and credit
    amounts for each family member?
Original author: Jefferson Stalin Espinoza Tomala
==============================================================================*/

;WITH FamilyMembers AS
(
    SELECT
        UPPER(LTRIM(RTRIM(Name))) AS member_key,
        MIN(LTRIM(RTRIM(Name))) AS family_member
    FROM dbo.Family_Data
    WHERE Name IS NOT NULL
    GROUP BY UPPER(LTRIM(RTRIM(Name)))
),
StatusTotals AS
(
    SELECT
        fm.family_member,
        COALESCE(
            NULLIF(LTRIM(RTRIM(tx.[Status])), ''),
            'Unknown'
        ) AS transaction_status,
        COUNT(*) AS transaction_count,
        SUM(COALESCE(TRY_CONVERT(decimal(18,2), tx.Debit), 0))
            AS total_debit,
        SUM(COALESCE(TRY_CONVERT(decimal(18,2), tx.Credit), 0))
            AS total_credit
    FROM dbo.FBS_Viza_Costmo AS tx
    INNER JOIN FamilyMembers AS fm
        ON fm.member_key = UPPER(LTRIM(RTRIM(tx.Member_Name)))
    GROUP BY
        fm.family_member,
        COALESCE(
            NULLIF(LTRIM(RTRIM(tx.[Status])), ''),
            'Unknown'
        )
),
RankedStatuses AS
(
    SELECT
        family_member,
        transaction_status,
        transaction_count,
        total_debit,
        total_credit,
        DENSE_RANK() OVER
        (
            PARTITION BY family_member
            ORDER BY total_debit DESC
        ) AS debit_rank,
        DENSE_RANK() OVER
        (
            PARTITION BY family_member
            ORDER BY total_credit DESC
        ) AS credit_rank
    FROM StatusTotals
)
SELECT
    family_member,
    transaction_status,
    transaction_count,
    total_debit,
    total_credit,
    debit_rank,
    credit_rank
FROM RankedStatuses
WHERE debit_rank = 1
   OR credit_rank = 1
ORDER BY
    family_member,
    transaction_status;
GO

/*==============================================================================
Q4. Which family members appear in both transaction systems, and how many
    transactions and what total amounts are recorded for each person in each
    system?
Original author: Jefferson Stalin Espinoza Tomala
==============================================================================*/

;WITH FamilyMembers AS
(
    SELECT
        UPPER(LTRIM(RTRIM(Name))) AS member_key,
        MIN(LTRIM(RTRIM(Name))) AS family_member
    FROM dbo.Family_Data
    WHERE Name IS NOT NULL
    GROUP BY UPPER(LTRIM(RTRIM(Name)))
),
FBSByMember AS
(
    SELECT
        UPPER(LTRIM(RTRIM(Member_Name))) AS member_key,
        COUNT(*) AS fbs_transaction_count,
        SUM(COALESCE(TRY_CONVERT(decimal(18,2), Debit), 0))
            AS fbs_total_debit,
        SUM(COALESCE(TRY_CONVERT(decimal(18,2), Credit), 0))
            AS fbs_total_credit
    FROM dbo.FBS_Viza_Costmo
    WHERE Member_Name IS NOT NULL
    GROUP BY UPPER(LTRIM(RTRIM(Member_Name)))
),
PlanetByMember AS
(
    SELECT
        UPPER(LTRIM(RTRIM(Card_Member))) AS member_key,
        COUNT(*) AS planet_transaction_count,
        SUM(COALESCE(TRY_CONVERT(decimal(18,2), Amount), 0))
            AS planet_total_amount
    FROM dbo.Planet_Express
    WHERE Card_Member IS NOT NULL
    GROUP BY UPPER(LTRIM(RTRIM(Card_Member)))
)
SELECT
    fm.family_member,
    fbs.fbs_transaction_count,
    fbs.fbs_total_debit,
    fbs.fbs_total_credit,
    fbs.fbs_total_debit + fbs.fbs_total_credit
        AS fbs_combined_recorded_amount,
    planet.planet_transaction_count,
    planet.planet_total_amount
FROM FamilyMembers AS fm
INNER JOIN FBSByMember AS fbs
    ON fm.member_key = fbs.member_key
INNER JOIN PlanetByMember AS planet
    ON fm.member_key = planet.member_key
ORDER BY
    fm.family_member;
GO

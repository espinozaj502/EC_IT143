/*
********************************************************************************
NAME:       EC_IT143_W5.2_MyFC_JSET.sql
PURPOSE:    Answer four questions for the MyFC community dataset.
AUTHOR:     Jefferson Stalin Espinoza Tomala

MODIFICATION LOG:
Ver.    Date         Author                                  Description
1.0     2026-11-24   Jefferson Stalin Espinoza Tomala       Initial version.

RUNTIME:
To be measured when executed in SQL Server Management Studio (SSMS).

NOTES:
This script uses the MyFC database and the dbo tables:
tblPlayerDim, tblPlayerFact, tblPositionDim, and tblTeamDim.
Each question is documented with its original author.
********************************************************************************
*/

USE [MyFC];
GO

SET NOCOUNT ON;
GO

/*==============================================================================
Q1. Which players have the highest recorded salaries within each playing
    position, and how have their recorded salaries changed across reporting
    dates?
Original author: Jefferson Stalin Espinoza Tomala
==============================================================================*/

;WITH SalaryHistory AS
(
    SELECT
        pos.p_id,
        pos.p_name,
        pl.pl_id,
        pl.pl_name,
        TRY_CONVERT(date, fact.as_of_date) AS report_date,
        TRY_CONVERT(decimal(18,2), fact.mtd_salary) AS salary
    FROM dbo.tblPlayerFact AS fact
    INNER JOIN dbo.tblPlayerDim AS pl
        ON fact.pl_id = pl.pl_id
    INNER JOIN dbo.tblPositionDim AS pos
        ON pl.p_id = pos.p_id
    WHERE TRY_CONVERT(date, fact.as_of_date) IS NOT NULL
      AND TRY_CONVERT(decimal(18,2), fact.mtd_salary) IS NOT NULL
),
SalaryChanges AS
(
    SELECT
        p_id,
        p_name,
        pl_id,
        pl_name,
        report_date,
        salary,
        LAG(salary) OVER
        (
            PARTITION BY pl_id
            ORDER BY report_date
        ) AS previous_salary
    FROM SalaryHistory
),
RankedSalaries AS
(
    SELECT
        p_id,
        p_name,
        pl_id,
        pl_name,
        report_date,
        salary,
        previous_salary,
        RANK() OVER
        (
            PARTITION BY p_id, report_date
            ORDER BY salary DESC
        ) AS salary_rank
    FROM SalaryChanges
)
SELECT
    p_name AS playing_position,
    pl_id,
    pl_name AS player_name,
    report_date,
    salary AS highest_recorded_salary,
    previous_salary,
    CASE
        WHEN previous_salary IS NULL THEN NULL
        ELSE salary - previous_salary
    END AS salary_change
FROM RankedSalaries
WHERE salary_rank = 1
ORDER BY
    report_date,
    playing_position,
    player_name;
GO

/*==============================================================================
Q2. How does the total recorded player salary compare among teams at each
    reporting date?
Original author: Jefferson Stalin Espinoza Tomala
==============================================================================*/

SELECT
    team.t_code AS team_code,
    TRY_CONVERT(date, fact.as_of_date) AS report_date,
    SUM(TRY_CONVERT(decimal(18,2), fact.mtd_salary)) AS total_recorded_salary,
    COUNT(DISTINCT pl.pl_id) AS players_with_salary
FROM dbo.tblPlayerFact AS fact
INNER JOIN dbo.tblPlayerDim AS pl
    ON fact.pl_id = pl.pl_id
INNER JOIN dbo.tblTeamDim AS team
    ON pl.t_id = team.t_id
WHERE TRY_CONVERT(date, fact.as_of_date) IS NOT NULL
  AND TRY_CONVERT(decimal(18,2), fact.mtd_salary) IS NOT NULL
GROUP BY
    team.t_code,
    TRY_CONVERT(date, fact.as_of_date)
ORDER BY
    report_date,
    total_recorded_salary DESC,
    team_code;
GO

/*==============================================================================
Q3. Which position has the most players assigned, and how does each position's
    player count compare to its p_target?
Original author: Nkazimulo Mishel Ndlovu
==============================================================================*/

SELECT
    pos.p_id,
    pos.p_code,
    pos.p_name AS playing_position,
    TRY_CONVERT(decimal(18,2), pos.p_target) AS target_player_count,
    COUNT(DISTINCT pl.pl_id) AS assigned_player_count,
    COUNT(DISTINCT pl.pl_id)
        - TRY_CONVERT(decimal(18,2), pos.p_target) AS difference_from_target,
    CASE
        WHEN TRY_CONVERT(decimal(18,2), pos.p_target) IS NULL
            THEN 'Target unavailable'
        WHEN COUNT(DISTINCT pl.pl_id)
             > TRY_CONVERT(decimal(18,2), pos.p_target)
            THEN 'Above target'
        WHEN COUNT(DISTINCT pl.pl_id)
             < TRY_CONVERT(decimal(18,2), pos.p_target)
            THEN 'Below target'
        ELSE 'At target'
    END AS target_status
FROM dbo.tblPositionDim AS pos
LEFT JOIN dbo.tblPlayerDim AS pl
    ON pos.p_id = pl.p_id
GROUP BY
    pos.p_id,
    pos.p_code,
    pos.p_name,
    pos.p_target
ORDER BY
    assigned_player_count DESC,
    playing_position;
GO

/*==============================================================================
Q4. How many players are assigned to each position within each team?
Original author: Jefferson Stalin Espinoza Tomala
==============================================================================*/

SELECT
    team.t_code AS team_code,
    pos.p_name AS playing_position,
    COUNT(DISTINCT pl.pl_id) AS assigned_player_count
FROM dbo.tblTeamDim AS team
CROSS JOIN dbo.tblPositionDim AS pos
LEFT JOIN dbo.tblPlayerDim AS pl
    ON pl.t_id = team.t_id
   AND pl.p_id = pos.p_id
GROUP BY
    team.t_code,
    pos.p_name
ORDER BY
    team_code,
    playing_position;
GO

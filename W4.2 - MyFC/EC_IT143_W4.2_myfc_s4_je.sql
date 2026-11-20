USE [EC_IT143_DA];
GO

CREATE OR ALTER VIEW dbo.v_myfc_players_per_team
AS
/*
****************************************************************************************************
NAME: dbo.v_myfc_players_per_team
PURPOSE: Create a view that counts players for each MyFC team.

MODIFICATION LOG:
Ver    Date         Author    Description
1.0    11/19/2026   JE        Created this script for EC IT143 - W4.2.

RUNTIME:
N/A - creates or updates a database view.

NOTES:
The view reads the MyFC team and player tables. A LEFT JOIN keeps teams even when they have no matching player rows. The view is stored in EC_IT143_DA.
****************************************************************************************************
*/

-- Q1: How many players are there on each team?
-- A1: The view groups players by team and counts player IDs.
SELECT
    t.t_id AS team_id,
    t.t_code AS team_code,
    COUNT(p.pl_id) AS player_count
FROM [MyFC].[dbo].[tblTeamDim] AS t
LEFT JOIN [MyFC].[dbo].[tblPlayerDim] AS p
    ON p.t_id = t.t_id
GROUP BY
    t.t_id,
    t.t_code;
GO

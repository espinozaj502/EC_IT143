USE [EC_IT143_DA];
GO

CREATE OR ALTER PROCEDURE dbo.usp_myfc_players_per_team_load
AS
/*
****************************************************************************************************
NAME: dbo.usp_myfc_players_per_team_load
PURPOSE: Create the MyFC players-per-team load stored procedure.

MODIFICATION LOG:
Ver    Date         Author    Description
1.0    11/19/2026   JE        Created this script for EC IT143 - W4.2.

RUNTIME:
Depends on the source MyFC tables and table sizes.

NOTES:
This procedure refreshes dbo.t_myfc_players_per_team from dbo.v_myfc_players_per_team and displays the results. It is stored in EC_IT143_DA.
****************************************************************************************************
*/

-- Q1: How many players are there on each team?
-- A1: The procedure reloads the team player-count summary from the view.
BEGIN
    SET NOCOUNT ON;

    -- 1) Reload data.
    TRUNCATE TABLE dbo.t_myfc_players_per_team;

    INSERT INTO dbo.t_myfc_players_per_team
    (
        team_id,
        team_code,
        player_count
    )
    SELECT
        v.team_id,
        v.team_code,
        v.player_count
    FROM dbo.v_myfc_players_per_team AS v;

    -- 2) Review results.
    SELECT t.*
    FROM dbo.t_myfc_players_per_team AS t
    ORDER BY t.team_code;
END;
GO

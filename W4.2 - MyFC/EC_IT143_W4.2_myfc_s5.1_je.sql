USE [EC_IT143_DA];
GO

-- Create the destination table from the view using SELECT INTO.
DROP TABLE IF EXISTS dbo.t_myfc_players_per_team;
GO

SELECT
    v.team_id,
    v.team_code,
    v.player_count
INTO dbo.t_myfc_players_per_team
FROM dbo.v_myfc_players_per_team AS v;
GO

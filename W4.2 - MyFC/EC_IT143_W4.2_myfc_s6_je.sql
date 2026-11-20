USE [EC_IT143_DA];
GO

-- 1) Reload data from the view.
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
GO

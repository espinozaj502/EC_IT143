USE [EC_IT143_DA];
GO

-- Refine the destination table with explicit data types and constraints.
DROP TABLE IF EXISTS dbo.t_myfc_players_per_team;
GO

CREATE TABLE dbo.t_myfc_players_per_team
(
    team_id INT NOT NULL,
    team_code VARCHAR(5) NOT NULL,
    player_count INT NOT NULL
        CONSTRAINT DF_t_myfc_players_per_team_player_count DEFAULT (0),
    CONSTRAINT PK_t_myfc_players_per_team
        PRIMARY KEY CLUSTERED (team_id ASC)
);
GO

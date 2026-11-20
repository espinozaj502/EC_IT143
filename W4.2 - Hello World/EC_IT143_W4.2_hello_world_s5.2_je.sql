
USE [EC_IT143_DA];
GO

-- STEP 5.2: Refine the table structure

-- Drop the existing table
DROP TABLE IF EXISTS dbo.t_hello_world;
GO

-- Create the table with improved structure
CREATE TABLE dbo.t_hello_world
(
    hello_world_id INT IDENTITY(1,1) NOT NULL,

    my_message VARCHAR(50) NOT NULL,

    current_date_time DATETIME NOT NULL
        CONSTRAINT DF_t_hello_world_current_date_time
        DEFAULT (GETDATE()),

    CONSTRAINT PK_t_hello_world
        PRIMARY KEY CLUSTERED (hello_world_id)
);
GO

-- Verify the table structure
EXEC sp_help 'dbo.t_hello_world';
GO
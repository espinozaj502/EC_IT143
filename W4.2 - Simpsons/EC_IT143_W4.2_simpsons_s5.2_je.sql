USE [EC_IT143_DA];
GO

-- Refine the destination table with explicit data types and a surrogate primary key.
DROP TABLE IF EXISTS dbo.t_simpsons_transactions_by_card_member;
GO

CREATE TABLE dbo.t_simpsons_transactions_by_card_member
(
    transaction_summary_id INT IDENTITY(1,1) NOT NULL,
    card_member NVARCHAR(50) NULL,
    transaction_count BIGINT NOT NULL
        CONSTRAINT DF_t_simpsons_transactions_by_card_member_count DEFAULT (0),
    CONSTRAINT PK_t_simpsons_transactions_by_card_member
        PRIMARY KEY CLUSTERED (transaction_summary_id ASC)
);
GO

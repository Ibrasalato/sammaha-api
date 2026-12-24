IF OBJECT_ID(N'[__EFMigrationsHistory]') IS NULL
BEGIN
    CREATE TABLE [__EFMigrationsHistory] (
        [MigrationId] nvarchar(150) NOT NULL,
        [ProductVersion] nvarchar(32) NOT NULL,
        CONSTRAINT [PK___EFMigrationsHistory] PRIMARY KEY ([MigrationId])
    );
END;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261013161522_Initial'
)
BEGIN
    CREATE SEQUENCE [InvoiceNo] AS int START WITH 1 INCREMENT BY 1 NO CYCLE;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261013161522_Initial'
)
BEGIN
    CREATE SEQUENCE [ListingNo] AS int START WITH 1001 INCREMENT BY 1 NO CYCLE;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261013161522_Initial'
)
BEGIN
    CREATE SEQUENCE [RequestNo] AS int START WITH 1001 INCREMENT BY 1 NO CYCLE;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261013161522_Initial'
)
BEGIN
    CREATE SEQUENCE [TicketNo] AS int START WITH 1 INCREMENT BY 1 NO CYCLE;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261013161522_Initial'
)
BEGIN
    CREATE TABLE [Auctions] (
        [Id] uniqueidentifier NOT NULL,
        [RequestId] uniqueidentifier NULL,
        [CandidateId] uniqueidentifier NULL,
        [ListingId] uniqueidentifier NULL,
        [Name] nvarchar(400) NOT NULL,
        [Type] nvarchar(400) NOT NULL,
        [RequesterId] uniqueidentifier NOT NULL,
        [OpeningPrice] decimal(12,2) NOT NULL,
        [MinIncrement] decimal(12,2) NOT NULL,
        [StartsAt] datetimeoffset NOT NULL,
        [EndsAt] datetimeoffset NOT NULL,
        [CurrentPrice] decimal(12,2) NOT NULL,
        [BidCount] int NOT NULL,
        [LeaderId] uniqueidentifier NULL,
        [Settled] bit NOT NULL,
        [WinnerId] uniqueidentifier NULL,
        [FinalPrice] decimal(12,2) NULL,
        [WonByRequester] bit NULL,
        [Extensions] int NOT NULL,
        [IsInvestment] bit NOT NULL,
        [BidDeposit] decimal(12,2) NULL,
        [RowVersion] rowversion NOT NULL,
        CONSTRAINT [PK_Auctions] PRIMARY KEY ([Id])
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261013161522_Initial'
)
BEGIN
    CREATE TABLE [AutoBids] (
        [AuctionId] uniqueidentifier NOT NULL,
        [UserId] uniqueidentifier NOT NULL,
        [Max] decimal(12,2) NOT NULL,
        [CreatedAt] datetimeoffset NOT NULL,
        CONSTRAINT [PK_AutoBids] PRIMARY KEY ([AuctionId], [UserId])
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261013161522_Initial'
)
BEGIN
    CREATE TABLE [BidDeposits] (
        [AuctionId] uniqueidentifier NOT NULL,
        [UserId] uniqueidentifier NOT NULL,
        [Amount] decimal(12,2) NOT NULL,
        [State] nvarchar(400) NOT NULL,
        [CreatedAt] datetimeoffset NOT NULL,
        CONSTRAINT [PK_BidDeposits] PRIMARY KEY ([AuctionId], [UserId])
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261013161522_Initial'
)
BEGIN
    CREATE TABLE [Bids] (
        [Id] uniqueidentifier NOT NULL,
        [AuctionId] uniqueidentifier NOT NULL,
        [UserId] uniqueidentifier NOT NULL,
        [Amount] decimal(12,2) NOT NULL,
        [CreatedAt] datetimeoffset NOT NULL,
        [Auto] bit NOT NULL,
        CONSTRAINT [PK_Bids] PRIMARY KEY ([Id])
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261013161522_Initial'
)
BEGIN
    CREATE TABLE [Events] (
        [Id] nvarchar(60) NOT NULL,
        [Title] nvarchar(400) NOT NULL,
        [TitleEn] nvarchar(400) NOT NULL,
        [Kind] nvarchar(400) NOT NULL,
        [StartsOn] nvarchar(400) NOT NULL,
        [EndsOn] nvarchar(400) NOT NULL,
        [Approx] bit NOT NULL,
        [City] nvarchar(400) NOT NULL,
        [Country] nvarchar(400) NOT NULL,
        [Description] nvarchar(2000) NOT NULL,
        [Url] nvarchar(400) NULL,
        [CityEn] nvarchar(400) NULL,
        [CountryEn] nvarchar(400) NULL,
        [DescriptionEn] nvarchar(2000) NULL,
        CONSTRAINT [PK_Events] PRIMARY KEY ([Id])
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261013161522_Initial'
)
BEGIN
    CREATE TABLE [Listings] (
        [Id] uniqueidentifier NOT NULL,
        [Number] nvarchar(400) NOT NULL,
        [ReservedId] uniqueidentifier NOT NULL,
        [Name] nvarchar(400) NOT NULL,
        [Type] nvarchar(400) NOT NULL,
        [SellerId] uniqueidentifier NOT NULL,
        [Mode] nvarchar(400) NOT NULL,
        [Price] decimal(12,2) NOT NULL,
        [CommissionRate] decimal(12,2) NOT NULL,
        [Status] nvarchar(400) NOT NULL,
        [CreatedAt] datetimeoffset NOT NULL,
        [StartsAt] datetimeoffset NOT NULL,
        [EndsAt] datetimeoffset NOT NULL,
        [AuctionId] uniqueidentifier NULL,
        [SoldPrice] decimal(12,2) NULL,
        [SoldAt] datetimeoffset NULL,
        [Payout] decimal(12,2) NULL,
        [PayoutPaid] bit NOT NULL,
        CONSTRAINT [PK_Listings] PRIMARY KEY ([Id])
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261013161522_Initial'
)
BEGIN
    CREATE TABLE [Notifications] (
        [Id] uniqueidentifier NOT NULL,
        [UserId] uniqueidentifier NOT NULL,
        [Kind] nvarchar(400) NOT NULL,
        [Title] nvarchar(400) NOT NULL,
        [Body] nvarchar(400) NOT NULL,
        [Link] nvarchar(400) NULL,
        [CreatedAt] datetimeoffset NOT NULL,
        [Read] bit NOT NULL,
        CONSTRAINT [PK_Notifications] PRIMARY KEY ([Id])
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261013161522_Initial'
)
BEGIN
    CREATE TABLE [OtpChallenges] (
        [Id] uniqueidentifier NOT NULL,
        [UserId] uniqueidentifier NOT NULL,
        [Purpose] nvarchar(400) NOT NULL,
        [Target] nvarchar(400) NOT NULL,
        [CodeHash] nvarchar(400) NOT NULL,
        [ExpiresAt] datetimeoffset NOT NULL,
        [Attempts] int NOT NULL,
        [Used] bit NOT NULL,
        CONSTRAINT [PK_OtpChallenges] PRIMARY KEY ([Id])
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261013161522_Initial'
)
BEGIN
    CREATE TABLE [Payments] (
        [Id] uniqueidentifier NOT NULL,
        [UserId] uniqueidentifier NOT NULL,
        [Purpose] nvarchar(400) NOT NULL,
        [Ref] uniqueidentifier NULL,
        [Amount] decimal(12,2) NOT NULL,
        [Status] nvarchar(400) NOT NULL,
        [ProviderId] nvarchar(400) NULL,
        [CreatedAt] datetimeoffset NOT NULL,
        [PaidAt] datetimeoffset NULL,
        CONSTRAINT [PK_Payments] PRIMARY KEY ([Id])
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261013161522_Initial'
)
BEGIN
    CREATE TABLE [ReservedNames] (
        [Id] uniqueidentifier NOT NULL,
        [Name] nvarchar(60) NOT NULL,
        [Normalized] nvarchar(400) NOT NULL,
        [Type] nvarchar(400) NOT NULL,
        [OwnerId] uniqueidentifier NULL,
        [OwnerName] nvarchar(400) NOT NULL,
        [Price] decimal(12,2) NOT NULL,
        [AcquiredAt] datetimeoffset NOT NULL,
        [Source] nvarchar(400) NOT NULL,
        [BaseName] nvarchar(400) NULL,
        [AuctionId] uniqueidentifier NULL,
        [CertCode] nvarchar(400) NOT NULL,
        CONSTRAINT [PK_ReservedNames] PRIMARY KEY ([Id])
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261013161522_Initial'
)
BEGIN
    CREATE TABLE [Tickets] (
        [Id] uniqueidentifier NOT NULL,
        [Number] nvarchar(400) NOT NULL,
        [Kind] nvarchar(400) NOT NULL,
        [Topic] nvarchar(400) NOT NULL,
        [Subject] nvarchar(400) NOT NULL,
        [Name] nvarchar(400) NOT NULL,
        [Phone] nvarchar(400) NOT NULL,
        [Email] nvarchar(400) NULL,
        [RefNumber] nvarchar(400) NULL,
        [Message] nvarchar(3000) NOT NULL,
        [UserId] uniqueidentifier NULL,
        [Status] nvarchar(400) NOT NULL,
        [Priority] nvarchar(400) NOT NULL,
        [Assignee] nvarchar(400) NULL,
        [CreatedAt] datetimeoffset NOT NULL,
        [UpdatedAt] datetimeoffset NOT NULL,
        CONSTRAINT [PK_Tickets] PRIMARY KEY ([Id])
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261013161522_Initial'
)
BEGIN
    CREATE TABLE [Users] (
        [Id] uniqueidentifier NOT NULL,
        [FullName] nvarchar(120) NOT NULL,
        [Phone] nvarchar(10) NOT NULL,
        [Email] nvarchar(160) NOT NULL,
        [NationalId] nvarchar(400) NULL,
        [Role] nvarchar(20) NOT NULL,
        [PasswordHash] nvarchar(400) NOT NULL,
        [CreatedAt] datetimeoffset NOT NULL,
        [AvatarUrl] nvarchar(max) NULL,
        [ShowAvatar] bit NOT NULL,
        [Active] bit NOT NULL,
        CONSTRAINT [PK_Users] PRIMARY KEY ([Id])
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261013161522_Initial'
)
BEGIN
    CREATE TABLE [WalletTxs] (
        [Id] uniqueidentifier NOT NULL,
        [UserId] uniqueidentifier NOT NULL,
        [Amount] decimal(12,2) NOT NULL,
        [Kind] nvarchar(400) NOT NULL,
        [Note] nvarchar(400) NOT NULL,
        [Ref] uniqueidentifier NULL,
        [CreatedAt] datetimeoffset NOT NULL,
        CONSTRAINT [PK_WalletTxs] PRIMARY KEY ([Id])
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261013161522_Initial'
)
BEGIN
    CREATE TABLE [Watches] (
        [AuctionId] uniqueidentifier NOT NULL,
        [UserId] uniqueidentifier NOT NULL,
        [NotifiedStart] bit NOT NULL,
        [NotifiedEnd] bit NOT NULL,
        CONSTRAINT [PK_Watches] PRIMARY KEY ([AuctionId], [UserId])
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261013161522_Initial'
)
BEGIN
    CREATE TABLE [TicketMessages] (
        [Id] uniqueidentifier NOT NULL,
        [TicketId] uniqueidentifier NOT NULL,
        [By] nvarchar(400) NOT NULL,
        [Author] nvarchar(400) NOT NULL,
        [Body] nvarchar(3000) NOT NULL,
        [Internal] bit NOT NULL,
        [CreatedAt] datetimeoffset NOT NULL,
        CONSTRAINT [PK_TicketMessages] PRIMARY KEY ([Id]),
        CONSTRAINT [FK_TicketMessages_Tickets_TicketId] FOREIGN KEY ([TicketId]) REFERENCES [Tickets] ([Id]) ON DELETE CASCADE
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261013161522_Initial'
)
BEGIN
    CREATE TABLE [Invoices] (
        [Id] uniqueidentifier NOT NULL,
        [Number] nvarchar(400) NOT NULL,
        [UserId] uniqueidentifier NOT NULL,
        [AuctionId] uniqueidentifier NULL,
        [ListingId] uniqueidentifier NULL,
        [Name] nvarchar(400) NOT NULL,
        [Type] nvarchar(400) NOT NULL,
        [Total] decimal(12,2) NOT NULL,
        [Vat] decimal(12,2) NOT NULL,
        [Subtotal] decimal(12,2) NOT NULL,
        [DepositApplied] decimal(12,2) NOT NULL,
        [AmountDue] decimal(12,2) NOT NULL,
        [Status] nvarchar(400) NOT NULL,
        [IssuedAt] datetimeoffset NOT NULL,
        [PaidAt] datetimeoffset NULL,
        [OwnerShare] decimal(12,2) NULL,
        [OwnerShareTo] uniqueidentifier NULL,
        [OwnerSharePaid] bit NOT NULL,
        CONSTRAINT [PK_Invoices] PRIMARY KEY ([Id]),
        CONSTRAINT [FK_Invoices_Users_UserId] FOREIGN KEY ([UserId]) REFERENCES [Users] ([Id]) ON DELETE NO ACTION
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261013161522_Initial'
)
BEGIN
    CREATE TABLE [Requests] (
        [Id] uniqueidentifier NOT NULL,
        [Number] nvarchar(400) NOT NULL,
        [UserId] uniqueidentifier NOT NULL,
        [Type] nvarchar(400) NOT NULL,
        [Kind] nvarchar(400) NOT NULL,
        [Status] nvarchar(400) NOT NULL,
        [DepositAmount] decimal(12,2) NOT NULL,
        [DepositPaid] bit NOT NULL,
        [DepositState] nvarchar(400) NOT NULL,
        [CreatedAt] datetimeoffset NOT NULL,
        [SubmittedAt] datetimeoffset NULL,
        [ReviewedAt] datetimeoffset NULL,
        [ReviewerId] uniqueidentifier NULL,
        [ReviewerName] nvarchar(400) NULL,
        [ReviewNote] nvarchar(1000) NULL,
        [CancelledAt] datetimeoffset NULL,
        [CancelledBy] nvarchar(400) NULL,
        [CancelReason] nvarchar(400) NULL,
        [BaseReservedId] uniqueidentifier NULL,
        [BaseName] nvarchar(400) NULL,
        CONSTRAINT [PK_Requests] PRIMARY KEY ([Id]),
        CONSTRAINT [FK_Requests_Users_UserId] FOREIGN KEY ([UserId]) REFERENCES [Users] ([Id]) ON DELETE NO ACTION
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261013161522_Initial'
)
BEGIN
    CREATE TABLE [Candidates] (
        [Id] uniqueidentifier NOT NULL,
        [RequestId] uniqueidentifier NOT NULL,
        [Position] int NOT NULL,
        [Name] nvarchar(400) NOT NULL,
        [Normalized] nvarchar(400) NOT NULL,
        [Status] nvarchar(400) NOT NULL,
        [SimilarJson] nvarchar(max) NOT NULL,
        [RejectReason] nvarchar(400) NULL,
        [AuctionId] uniqueidentifier NULL,
        [WithdrawnAt] datetimeoffset NULL,
        CONSTRAINT [PK_Candidates] PRIMARY KEY ([Id]),
        CONSTRAINT [FK_Candidates_Requests_RequestId] FOREIGN KEY ([RequestId]) REFERENCES [Requests] ([Id]) ON DELETE CASCADE
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261013161522_Initial'
)
BEGIN
    CREATE INDEX [IX_Auctions_Settled_EndsAt] ON [Auctions] ([Settled], [EndsAt]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261013161522_Initial'
)
BEGIN
    CREATE INDEX [IX_Auctions_StartsAt] ON [Auctions] ([StartsAt]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261013161522_Initial'
)
BEGIN
    CREATE INDEX [IX_Bids_AuctionId_Amount] ON [Bids] ([AuctionId], [Amount]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261013161522_Initial'
)
BEGIN
    CREATE INDEX [IX_Candidates_Normalized] ON [Candidates] ([Normalized]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261013161522_Initial'
)
BEGIN
    CREATE INDEX [IX_Candidates_RequestId] ON [Candidates] ([RequestId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261013161522_Initial'
)
BEGIN
    CREATE INDEX [IX_Invoices_AuctionId] ON [Invoices] ([AuctionId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261013161522_Initial'
)
BEGIN
    CREATE UNIQUE INDEX [IX_Invoices_Number] ON [Invoices] ([Number]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261013161522_Initial'
)
BEGIN
    CREATE INDEX [IX_Invoices_UserId] ON [Invoices] ([UserId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261013161522_Initial'
)
BEGIN
    CREATE INDEX [IX_Listings_Mode_Status] ON [Listings] ([Mode], [Status]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261013161522_Initial'
)
BEGIN
    CREATE UNIQUE INDEX [IX_Listings_Number] ON [Listings] ([Number]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261013161522_Initial'
)
BEGIN
    CREATE INDEX [IX_Listings_ReservedId_Status] ON [Listings] ([ReservedId], [Status]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261013161522_Initial'
)
BEGIN
    CREATE INDEX [IX_Notifications_UserId_CreatedAt] ON [Notifications] ([UserId], [CreatedAt]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261013161522_Initial'
)
BEGIN
    CREATE INDEX [IX_Payments_ProviderId] ON [Payments] ([ProviderId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261013161522_Initial'
)
BEGIN
    CREATE UNIQUE INDEX [IX_Requests_Number] ON [Requests] ([Number]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261013161522_Initial'
)
BEGIN
    CREATE INDEX [IX_Requests_Status] ON [Requests] ([Status]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261013161522_Initial'
)
BEGIN
    CREATE INDEX [IX_Requests_UserId_CreatedAt] ON [Requests] ([UserId], [CreatedAt]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261013161522_Initial'
)
BEGIN
    CREATE INDEX [IX_ReservedNames_CertCode] ON [ReservedNames] ([CertCode]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261013161522_Initial'
)
BEGIN
    CREATE UNIQUE INDEX [IX_ReservedNames_Normalized] ON [ReservedNames] ([Normalized]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261013161522_Initial'
)
BEGIN
    CREATE INDEX [IX_ReservedNames_OwnerId] ON [ReservedNames] ([OwnerId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261013161522_Initial'
)
BEGIN
    CREATE INDEX [IX_TicketMessages_TicketId] ON [TicketMessages] ([TicketId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261013161522_Initial'
)
BEGIN
    CREATE UNIQUE INDEX [IX_Tickets_Number] ON [Tickets] ([Number]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261013161522_Initial'
)
BEGIN
    CREATE INDEX [IX_Tickets_Phone] ON [Tickets] ([Phone]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261013161522_Initial'
)
BEGIN
    CREATE UNIQUE INDEX [IX_Users_Email] ON [Users] ([Email]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261013161522_Initial'
)
BEGIN
    CREATE UNIQUE INDEX [IX_Users_Phone] ON [Users] ([Phone]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261013161522_Initial'
)
BEGIN
    CREATE INDEX [IX_WalletTxs_UserId_CreatedAt] ON [WalletTxs] ([UserId], [CreatedAt]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261013161522_Initial'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20261013161522_Initial', N'10.0.13');
END;

COMMIT;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261013163037_RefreshTokens'
)
BEGIN
    ALTER TABLE [Users] ADD [SecurityStamp] nvarchar(32) NOT NULL DEFAULT N'';
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261013163037_RefreshTokens'
)
BEGIN
    CREATE TABLE [RefreshTokens] (
        [Id] uniqueidentifier NOT NULL,
        [UserId] uniqueidentifier NOT NULL,
        [TokenHash] nvarchar(64) NOT NULL,
        [FamilyId] uniqueidentifier NOT NULL,
        [CreatedAt] datetimeoffset NOT NULL,
        [ExpiresAt] datetimeoffset NOT NULL,
        [RevokedAt] datetimeoffset NULL,
        [RevokedReason] nvarchar(400) NULL,
        [ReplacedById] uniqueidentifier NULL,
        [CreatedByIp] nvarchar(400) NULL,
        [UserAgent] nvarchar(400) NULL,
        CONSTRAINT [PK_RefreshTokens] PRIMARY KEY ([Id])
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261013163037_RefreshTokens'
)
BEGIN
    CREATE INDEX [IX_RefreshTokens_FamilyId] ON [RefreshTokens] ([FamilyId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261013163037_RefreshTokens'
)
BEGIN
    CREATE UNIQUE INDEX [IX_RefreshTokens_TokenHash] ON [RefreshTokens] ([TokenHash]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261013163037_RefreshTokens'
)
BEGIN
    CREATE INDEX [IX_RefreshTokens_UserId_RevokedAt] ON [RefreshTokens] ([UserId], [RevokedAt]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261013163037_RefreshTokens'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20261013163037_RefreshTokens', N'10.0.13');
END;

COMMIT;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014043820_PlatformSettings'
)
BEGIN
    ALTER TABLE [Users] ADD [FailedLogins] int NOT NULL DEFAULT 0;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014043820_PlatformSettings'
)
BEGIN
    ALTER TABLE [Users] ADD [LastLoginAt] datetimeoffset NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014043820_PlatformSettings'
)
BEGIN
    ALTER TABLE [Users] ADD [LockedUntil] datetimeoffset NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014043820_PlatformSettings'
)
BEGIN
    ALTER TABLE [Users] ADD [NotifyOutbid] bit NOT NULL DEFAULT CAST(1 AS bit);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014043820_PlatformSettings'
)
BEGIN
    ALTER TABLE [Users] ADD [NotifyReminders] bit NOT NULL DEFAULT CAST(1 AS bit);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014043820_PlatformSettings'
)
BEGIN
    ALTER TABLE [Users] ADD [NotifyRequests] bit NOT NULL DEFAULT CAST(1 AS bit);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014043820_PlatformSettings'
)
BEGIN
    ALTER TABLE [Users] ADD [NotifyResults] bit NOT NULL DEFAULT CAST(1 AS bit);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014043820_PlatformSettings'
)
BEGIN
    CREATE TABLE [PlatformSettings] (
        [Id] int NOT NULL,
        [RequestsOpen] bit NOT NULL,
        [RequestsClosedNote] nvarchar(300) NULL,
        [CompoundOpen] bit NOT NULL,
        [CompoundClosedNote] nvarchar(300) NULL,
        [ResaleAuctionOpen] bit NOT NULL,
        [InstantSaleOpen] bit NOT NULL,
        [SaleClosedNote] nvarchar(300) NULL,
        [InvestmentOpen] bit NOT NULL,
        [InvestmentClosedNote] nvarchar(300) NULL,
        [SignupOpen] bit NOT NULL,
        [SupportEmail] nvarchar(160) NOT NULL,
        [SupportPhone] nvarchar(30) NOT NULL,
        [WhatsApp] nvarchar(30) NOT NULL,
        [AnnouncementOn] bit NOT NULL,
        [Announcement] nvarchar(400) NULL,
        [AnnouncementTone] nvarchar(10) NOT NULL,
        [Maintenance] bit NOT NULL,
        [MaintenanceNote] nvarchar(300) NULL,
        [PasswordMinLength] int NOT NULL,
        [MaxLoginAttempts] int NOT NULL,
        [LockoutMinutes] int NOT NULL,
        [StaffIdleMinutes] int NOT NULL,
        [UpdatedAt] datetimeoffset NOT NULL,
        [UpdatedBy] nvarchar(120) NULL,
        CONSTRAINT [PK_PlatformSettings] PRIMARY KEY ([Id]),
        CONSTRAINT [CK_PlatformSettings_Single] CHECK ([Id] = 1)
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014043820_PlatformSettings'
)
BEGIN
    CREATE TABLE [SettingsChanges] (
        [Id] bigint NOT NULL IDENTITY,
        [At] datetimeoffset NOT NULL,
        [UserId] uniqueidentifier NOT NULL,
        [UserName] nvarchar(120) NOT NULL,
        [Field] nvarchar(60) NOT NULL,
        [OldValue] nvarchar(400) NULL,
        [NewValue] nvarchar(400) NULL,
        CONSTRAINT [PK_SettingsChanges] PRIMARY KEY ([Id])
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014043820_PlatformSettings'
)
BEGIN
    CREATE INDEX [IX_SettingsChanges_At] ON [SettingsChanges] ([At]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014043820_PlatformSettings'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20261014043820_PlatformSettings', N'10.0.13');
END;

COMMIT;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014051334_StaffRolesAuctionControl'
)
BEGIN
    ALTER TABLE [Users] ADD [StaffRoleId] uniqueidentifier NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014051334_StaffRolesAuctionControl'
)
BEGIN
    ALTER TABLE [Tickets] ADD [AssigneeId] uniqueidentifier NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014051334_StaffRolesAuctionControl'
)
BEGIN
    ALTER TABLE [PlatformSettings] ADD [ComplaintEmails] nvarchar(400) NOT NULL DEFAULT N'';
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014051334_StaffRolesAuctionControl'
)
BEGIN
    ALTER TABLE [PlatformSettings] ADD [InquiryEmails] nvarchar(400) NOT NULL DEFAULT N'';
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014051334_StaffRolesAuctionControl'
)
BEGIN
    ALTER TABLE [PlatformSettings] ADD [ReportEmails] nvarchar(400) NOT NULL DEFAULT N'';
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014051334_StaffRolesAuctionControl'
)
BEGIN
    ALTER TABLE [PlatformSettings] ADD [SuggestionEmails] nvarchar(400) NOT NULL DEFAULT N'';
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014051334_StaffRolesAuctionControl'
)
BEGIN
    ALTER TABLE [PlatformSettings] ADD [TicketsRestrictToHandlers] bit NOT NULL DEFAULT CAST(0 AS bit);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014051334_StaffRolesAuctionControl'
)
BEGIN
    ALTER TABLE [Auctions] ADD [CancelReason] nvarchar(300) NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014051334_StaffRolesAuctionControl'
)
BEGIN
    ALTER TABLE [Auctions] ADD [CancelledAt] datetimeoffset NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014051334_StaffRolesAuctionControl'
)
BEGIN
    ALTER TABLE [Auctions] ADD [PauseReason] nvarchar(300) NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014051334_StaffRolesAuctionControl'
)
BEGIN
    ALTER TABLE [Auctions] ADD [PausedAt] datetimeoffset NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014051334_StaffRolesAuctionControl'
)
BEGIN
    CREATE TABLE [StaffRoles] (
        [Id] uniqueidentifier NOT NULL,
        [Name] nvarchar(60) NOT NULL,
        [Description] nvarchar(200) NULL,
        [Permissions] nvarchar(1000) NOT NULL,
        [IsSystem] bit NOT NULL,
        [CreatedAt] datetimeoffset NOT NULL,
        CONSTRAINT [PK_StaffRoles] PRIMARY KEY ([Id])
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014051334_StaffRolesAuctionControl'
)
BEGIN
    CREATE TABLE [TicketRoutes] (
        [Kind] nvarchar(20) NOT NULL,
        [UserId] uniqueidentifier NOT NULL,
        CONSTRAINT [PK_TicketRoutes] PRIMARY KEY ([Kind], [UserId]),
        CONSTRAINT [FK_TicketRoutes_Users_UserId] FOREIGN KEY ([UserId]) REFERENCES [Users] ([Id]) ON DELETE CASCADE
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014051334_StaffRolesAuctionControl'
)
BEGIN
    IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'Id', N'CreatedAt', N'Description', N'IsSystem', N'Name', N'Permissions') AND [object_id] = OBJECT_ID(N'[StaffRoles]'))
        SET IDENTITY_INSERT [StaffRoles] ON;
    EXEC(N'INSERT INTO [StaffRoles] ([Id], [CreatedAt], [Description], [IsSystem], [Name], [Permissions])
    VALUES (''5a3f0000-0000-4000-8000-0000000000c1'', ''2026-10-14T00:00:00.0000000+00:00'', N''مراجعة الطلبات وفتح المزادات والرد على الشكاوى'', CAST(1 AS bit), N''لجنة الاعتماد'', N''overview.view,requests.view,requests.review,requests.cancel,auctions.schedule,invoices.view,tickets.view,tickets.reply,tickets.manage,events.manage,users.view'')');
    IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'Id', N'CreatedAt', N'Description', N'IsSystem', N'Name', N'Permissions') AND [object_id] = OBJECT_ID(N'[StaffRoles]'))
        SET IDENTITY_INSERT [StaffRoles] OFF;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014051334_StaffRolesAuctionControl'
)
BEGIN
    CREATE INDEX [IX_Users_StaffRoleId] ON [Users] ([StaffRoleId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014051334_StaffRolesAuctionControl'
)
BEGIN
    CREATE INDEX [IX_Tickets_AssigneeId_Status] ON [Tickets] ([AssigneeId], [Status]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014051334_StaffRolesAuctionControl'
)
BEGIN
    CREATE UNIQUE INDEX [IX_StaffRoles_Name] ON [StaffRoles] ([Name]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014051334_StaffRolesAuctionControl'
)
BEGIN
    CREATE INDEX [IX_TicketRoutes_UserId] ON [TicketRoutes] ([UserId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014051334_StaffRolesAuctionControl'
)
BEGIN
    ALTER TABLE [Users] ADD CONSTRAINT [FK_Users_StaffRoles_StaffRoleId] FOREIGN KEY ([StaffRoleId]) REFERENCES [StaffRoles] ([Id]) ON DELETE NO ACTION;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014051334_StaffRolesAuctionControl'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20261014051334_StaffRolesAuctionControl', N'10.0.13');
END;

COMMIT;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014052327_OwnerProfile'
)
BEGIN
    DROP INDEX [IX_Users_Phone] ON [Users];
    DECLARE @var nvarchar(max);
    SELECT @var = QUOTENAME([d].[name])
    FROM [sys].[default_constraints] [d]
    INNER JOIN [sys].[columns] [c] ON [d].[parent_column_id] = [c].[column_id] AND [d].[parent_object_id] = [c].[object_id]
    WHERE ([d].[parent_object_id] = OBJECT_ID(N'[Users]') AND [c].[name] = N'Phone');
    IF @var IS NOT NULL EXEC(N'ALTER TABLE [Users] DROP CONSTRAINT ' + @var + ';');
    ALTER TABLE [Users] ALTER COLUMN [Phone] nvarchar(16) NOT NULL;
    CREATE UNIQUE INDEX [IX_Users_Phone] ON [Users] ([Phone]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014052327_OwnerProfile'
)
BEGIN
    DECLARE @var1 nvarchar(max);
    SELECT @var1 = QUOTENAME([d].[name])
    FROM [sys].[default_constraints] [d]
    INNER JOIN [sys].[columns] [c] ON [d].[parent_column_id] = [c].[column_id] AND [d].[parent_object_id] = [c].[object_id]
    WHERE ([d].[parent_object_id] = OBJECT_ID(N'[Users]') AND [c].[name] = N'NationalId');
    IF @var1 IS NOT NULL EXEC(N'ALTER TABLE [Users] DROP CONSTRAINT ' + @var1 + ';');
    ALTER TABLE [Users] ALTER COLUMN [NationalId] nvarchar(20) NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014052327_OwnerProfile'
)
BEGIN
    ALTER TABLE [Users] ADD [AddressCity] nvarchar(60) NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014052327_OwnerProfile'
)
BEGIN
    ALTER TABLE [Users] ADD [AddressCountry] nvarchar(2) NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014052327_OwnerProfile'
)
BEGIN
    ALTER TABLE [Users] ADD [AltPhone] nvarchar(16) NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014052327_OwnerProfile'
)
BEGIN
    ALTER TABLE [Users] ADD [BirthDate] date NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014052327_OwnerProfile'
)
BEGIN
    ALTER TABLE [Users] ADD [District] nvarchar(80) NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014052327_OwnerProfile'
)
BEGIN
    ALTER TABLE [Users] ADD [EmailVerifiedAt] datetimeoffset NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014052327_OwnerProfile'
)
BEGIN
    ALTER TABLE [Users] ADD [FamilyName] nvarchar(30) NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014052327_OwnerProfile'
)
BEGIN
    ALTER TABLE [Users] ADD [FatherName] nvarchar(30) NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014052327_OwnerProfile'
)
BEGIN
    ALTER TABLE [Users] ADD [FirstName] nvarchar(30) NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014052327_OwnerProfile'
)
BEGIN
    ALTER TABLE [Users] ADD [Gender] nvarchar(6) NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014052327_OwnerProfile'
)
BEGIN
    ALTER TABLE [Users] ADD [GrandfatherName] nvarchar(30) NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014052327_OwnerProfile'
)
BEGIN
    ALTER TABLE [Users] ADD [Nationality] nvarchar(2) NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014052327_OwnerProfile'
)
BEGIN
    ALTER TABLE [Users] ADD [PostalCode] nvarchar(10) NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014052327_OwnerProfile'
)
BEGIN
    ALTER TABLE [Users] ADD [ResidenceCity] nvarchar(60) NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014052327_OwnerProfile'
)
BEGIN
    ALTER TABLE [Users] ADD [ResidenceCountry] nvarchar(2) NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014052327_OwnerProfile'
)
BEGIN
    ALTER TABLE [Users] ADD [Street] nvarchar(120) NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014052327_OwnerProfile'
)
BEGIN
    EXEC(N'CREATE UNIQUE INDEX [IX_Users_NationalId] ON [Users] ([NationalId]) WHERE [NationalId] IS NOT NULL');
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014052327_OwnerProfile'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20261014052327_OwnerProfile', N'10.0.13');
END;

COMMIT;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014064910_CrmFinanceReports'
)
BEGIN
    CREATE SEQUENCE [AuctionNo] AS int START WITH 1001 INCREMENT BY 1 NO CYCLE;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014064910_CrmFinanceReports'
)
BEGIN
    CREATE SEQUENCE [WithdrawalNo] AS int START WITH 1001 INCREMENT BY 1 NO CYCLE;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014064910_CrmFinanceReports'
)
BEGIN
    ALTER TABLE [Auctions] ADD [Number] nvarchar(20) NOT NULL DEFAULT N'';
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014064910_CrmFinanceReports'
)
BEGIN
    CREATE TABLE [BankAccounts] (
        [UserId] uniqueidentifier NOT NULL,
        [Iban] nvarchar(34) NOT NULL,
        [BankName] nvarchar(80) NOT NULL,
        [AccountName] nvarchar(120) NOT NULL,
        [DocName] nvarchar(120) NOT NULL,
        [DocType] nvarchar(40) NOT NULL,
        [DocBytes] varbinary(max) NOT NULL,
        [Status] nvarchar(20) NOT NULL,
        [RejectReason] nvarchar(300) NULL,
        [ReviewedBy] nvarchar(120) NULL,
        [ReviewedAt] datetimeoffset NULL,
        [UpdatedAt] datetimeoffset NOT NULL,
        CONSTRAINT [PK_BankAccounts] PRIMARY KEY ([UserId]),
        CONSTRAINT [FK_BankAccounts_Users_UserId] FOREIGN KEY ([UserId]) REFERENCES [Users] ([Id]) ON DELETE CASCADE
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014064910_CrmFinanceReports'
)
BEGIN
    CREATE TABLE [Withdrawals] (
        [Id] uniqueidentifier NOT NULL,
        [Number] nvarchar(20) NOT NULL,
        [UserId] uniqueidentifier NOT NULL,
        [Amount] decimal(12,2) NOT NULL,
        [Iban] nvarchar(34) NOT NULL,
        [BankName] nvarchar(80) NOT NULL,
        [AccountName] nvarchar(120) NOT NULL,
        [Status] nvarchar(20) NOT NULL,
        [ByStaff] bit NOT NULL,
        [CreatedAt] datetimeoffset NOT NULL,
        [ProcessedAt] datetimeoffset NULL,
        [ProcessedBy] nvarchar(120) NULL,
        [TransferRef] nvarchar(60) NULL,
        [Note] nvarchar(300) NULL,
        CONSTRAINT [PK_Withdrawals] PRIMARY KEY ([Id]),
        CONSTRAINT [FK_Withdrawals_Users_UserId] FOREIGN KEY ([UserId]) REFERENCES [Users] ([Id]) ON DELETE NO ACTION
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014064910_CrmFinanceReports'
)
BEGIN
    CREATE INDEX [IX_Auctions_Number] ON [Auctions] ([Number]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014064910_CrmFinanceReports'
)
BEGIN
    CREATE INDEX [IX_BankAccounts_Status] ON [BankAccounts] ([Status]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014064910_CrmFinanceReports'
)
BEGIN
    CREATE INDEX [IX_Withdrawals_Status_CreatedAt] ON [Withdrawals] ([Status], [CreatedAt]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014064910_CrmFinanceReports'
)
BEGIN
    CREATE INDEX [IX_Withdrawals_UserId] ON [Withdrawals] ([UserId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014064910_CrmFinanceReports'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20261014064910_CrmFinanceReports', N'10.0.13');
END;

COMMIT;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014084537_ActivityAndDelegation'
)
BEGIN
    ALTER TABLE [RefreshTokens] ADD [DelegationId] uniqueidentifier NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014084537_ActivityAndDelegation'
)
BEGIN
    CREATE TABLE [ActivityLogs] (
        [Id] bigint NOT NULL IDENTITY,
        [At] datetimeoffset NOT NULL,
        [ActorId] uniqueidentifier NULL,
        [ActorName] nvarchar(120) NOT NULL,
        [ActorRole] nvarchar(20) NOT NULL,
        [OnBehalfOfId] uniqueidentifier NULL,
        [OnBehalfOfName] nvarchar(120) NULL,
        [Action] nvarchar(80) NOT NULL,
        [Category] nvarchar(20) NOT NULL,
        [Details] nvarchar(500) NULL,
        [Success] bit NOT NULL,
        [Error] nvarchar(300) NULL,
        [Ip] nvarchar(64) NULL,
        [UserAgent] nvarchar(200) NULL,
        CONSTRAINT [PK_ActivityLogs] PRIMARY KEY ([Id])
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014084537_ActivityAndDelegation'
)
BEGIN
    CREATE TABLE [Delegations] (
        [Id] uniqueidentifier NOT NULL,
        [OwnerId] uniqueidentifier NOT NULL,
        [DelegateUserId] uniqueidentifier NULL,
        [FullName] nvarchar(120) NOT NULL,
        [NationalId] nvarchar(20) NOT NULL,
        [Phone] nvarchar(16) NOT NULL,
        [Email] nvarchar(160) NOT NULL,
        [Capacity] nvarchar(20) NOT NULL,
        [CapacityNote] nvarchar(100) NULL,
        [Scopes] nvarchar(200) NOT NULL,
        [Permanent] bit NOT NULL,
        [StartsAt] datetimeoffset NOT NULL,
        [EndsAt] datetimeoffset NULL,
        [CreatedAt] datetimeoffset NOT NULL,
        [RevokedAt] datetimeoffset NULL,
        [RevokedBy] nvarchar(120) NULL,
        [LastUsedAt] datetimeoffset NULL,
        CONSTRAINT [PK_Delegations] PRIMARY KEY ([Id]),
        CONSTRAINT [FK_Delegations_Users_OwnerId] FOREIGN KEY ([OwnerId]) REFERENCES [Users] ([Id]) ON DELETE CASCADE
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014084537_ActivityAndDelegation'
)
BEGIN
    CREATE INDEX [IX_ActivityLogs_ActorId] ON [ActivityLogs] ([ActorId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014084537_ActivityAndDelegation'
)
BEGIN
    CREATE INDEX [IX_ActivityLogs_At] ON [ActivityLogs] ([At]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014084537_ActivityAndDelegation'
)
BEGIN
    CREATE INDEX [IX_ActivityLogs_Category_At] ON [ActivityLogs] ([Category], [At]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014084537_ActivityAndDelegation'
)
BEGIN
    CREATE INDEX [IX_Delegations_DelegateUserId] ON [Delegations] ([DelegateUserId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014084537_ActivityAndDelegation'
)
BEGIN
    CREATE INDEX [IX_Delegations_NationalId_Phone] ON [Delegations] ([NationalId], [Phone]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014084537_ActivityAndDelegation'
)
BEGIN
    CREATE INDEX [IX_Delegations_OwnerId] ON [Delegations] ([OwnerId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014084537_ActivityAndDelegation'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20261014084537_ActivityAndDelegation', N'10.0.13');
END;

COMMIT;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014094245_CertificatesAndLatinNames'
)
BEGIN
    CREATE SEQUENCE [CertificateNo] AS int START WITH 1 INCREMENT BY 1 NO CYCLE;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014094245_CertificatesAndLatinNames'
)
BEGIN
    ALTER TABLE [Users] ADD [FullNameEn] nvarchar(120) NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014094245_CertificatesAndLatinNames'
)
BEGIN
    ALTER TABLE [ReservedNames] ADD [LatinName] nvarchar(80) NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014094245_CertificatesAndLatinNames'
)
BEGIN
    CREATE TABLE [Certificates] (
        [Id] uniqueidentifier NOT NULL,
        [Number] nvarchar(24) NOT NULL,
        [OwnerId] uniqueidentifier NOT NULL,
        [Scope] nvarchar(12) NOT NULL,
        [OwnerNameAr] nvarchar(160) NOT NULL,
        [OwnerNameEn] nvarchar(160) NOT NULL,
        [NationalId] nvarchar(20) NULL,
        [Nationality] nvarchar(4) NULL,
        [ItemsJson] nvarchar(400) NOT NULL,
        [ItemCount] int NOT NULL,
        [IssuedAt] datetimeoffset NOT NULL,
        [Signature] nvarchar(40) NOT NULL,
        [RevokedAt] datetimeoffset NULL,
        [RevokedBy] nvarchar(120) NULL,
        [RevokeReason] nvarchar(300) NULL,
        CONSTRAINT [PK_Certificates] PRIMARY KEY ([Id])
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014094245_CertificatesAndLatinNames'
)
BEGIN
    CREATE UNIQUE INDEX [IX_Certificates_Number] ON [Certificates] ([Number]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014094245_CertificatesAndLatinNames'
)
BEGIN
    CREATE INDEX [IX_Certificates_OwnerId] ON [Certificates] ([OwnerId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014094245_CertificatesAndLatinNames'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20261014094245_CertificatesAndLatinNames', N'10.0.13');
END;

COMMIT;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014100242_CertificateItemsMax'
)
BEGIN
    DECLARE @var2 nvarchar(max);
    SELECT @var2 = QUOTENAME([d].[name])
    FROM [sys].[default_constraints] [d]
    INNER JOIN [sys].[columns] [c] ON [d].[parent_column_id] = [c].[column_id] AND [d].[parent_object_id] = [c].[object_id]
    WHERE ([d].[parent_object_id] = OBJECT_ID(N'[Certificates]') AND [c].[name] = N'ItemsJson');
    IF @var2 IS NOT NULL EXEC(N'ALTER TABLE [Certificates] DROP CONSTRAINT ' + @var2 + ';');
    ALTER TABLE [Certificates] ALTER COLUMN [ItemsJson] nvarchar(max) NOT NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014100242_CertificateItemsMax'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20261014100242_CertificateItemsMax', N'10.0.13');
END;

COMMIT;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014120048_NameExceptions'
)
BEGIN
    ALTER TABLE [Candidates] ADD [ExceptedAt] datetimeoffset NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014120048_NameExceptions'
)
BEGIN
    ALTER TABLE [Candidates] ADD [ExceptedBy] nvarchar(400) NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014120048_NameExceptions'
)
BEGIN
    ALTER TABLE [Candidates] ADD [ExceptionFee] decimal(12,2) NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014120048_NameExceptions'
)
BEGIN
    ALTER TABLE [Candidates] ADD [ExceptionReason] nvarchar(400) NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014120048_NameExceptions'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20261014120048_NameExceptions', N'10.0.13');
END;

COMMIT;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014122249_DepositSetting'
)
BEGIN
    ALTER TABLE [PlatformSettings] ADD [DepositAmount] decimal(12,2) NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014122249_DepositSetting'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20261014122249_DepositSetting', N'10.0.13');
END;

COMMIT;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014124513_AuctionGuaranteesIcoNames'
)
BEGIN
    DECLARE @var3 nvarchar(max);
    SELECT @var3 = QUOTENAME([d].[name])
    FROM [sys].[default_constraints] [d]
    INNER JOIN [sys].[columns] [c] ON [d].[parent_column_id] = [c].[column_id] AND [d].[parent_object_id] = [c].[object_id]
    WHERE ([d].[parent_object_id] = OBJECT_ID(N'[Candidates]') AND [c].[name] = N'ExceptedAt');
    IF @var3 IS NOT NULL EXEC(N'ALTER TABLE [Candidates] DROP CONSTRAINT ' + @var3 + ';');
    ALTER TABLE [Candidates] DROP COLUMN [ExceptedAt];
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014124513_AuctionGuaranteesIcoNames'
)
BEGIN
    DECLARE @var4 nvarchar(max);
    SELECT @var4 = QUOTENAME([d].[name])
    FROM [sys].[default_constraints] [d]
    INNER JOIN [sys].[columns] [c] ON [d].[parent_column_id] = [c].[column_id] AND [d].[parent_object_id] = [c].[object_id]
    WHERE ([d].[parent_object_id] = OBJECT_ID(N'[Candidates]') AND [c].[name] = N'ExceptedBy');
    IF @var4 IS NOT NULL EXEC(N'ALTER TABLE [Candidates] DROP CONSTRAINT ' + @var4 + ';');
    ALTER TABLE [Candidates] DROP COLUMN [ExceptedBy];
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014124513_AuctionGuaranteesIcoNames'
)
BEGIN
    DECLARE @var5 nvarchar(max);
    SELECT @var5 = QUOTENAME([d].[name])
    FROM [sys].[default_constraints] [d]
    INNER JOIN [sys].[columns] [c] ON [d].[parent_column_id] = [c].[column_id] AND [d].[parent_object_id] = [c].[object_id]
    WHERE ([d].[parent_object_id] = OBJECT_ID(N'[Candidates]') AND [c].[name] = N'ExceptionFee');
    IF @var5 IS NOT NULL EXEC(N'ALTER TABLE [Candidates] DROP CONSTRAINT ' + @var5 + ';');
    ALTER TABLE [Candidates] DROP COLUMN [ExceptionFee];
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014124513_AuctionGuaranteesIcoNames'
)
BEGIN
    DECLARE @var6 nvarchar(max);
    SELECT @var6 = QUOTENAME([d].[name])
    FROM [sys].[default_constraints] [d]
    INNER JOIN [sys].[columns] [c] ON [d].[parent_column_id] = [c].[column_id] AND [d].[parent_object_id] = [c].[object_id]
    WHERE ([d].[parent_object_id] = OBJECT_ID(N'[Candidates]') AND [c].[name] = N'ExceptionReason');
    IF @var6 IS NOT NULL EXEC(N'ALTER TABLE [Candidates] DROP CONSTRAINT ' + @var6 + ';');
    ALTER TABLE [Candidates] DROP COLUMN [ExceptionReason];
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014124513_AuctionGuaranteesIcoNames'
)
BEGIN
    ALTER TABLE [ReservedNames] ADD [ForfeitedAt] datetimeoffset NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014124513_AuctionGuaranteesIcoNames'
)
BEGIN
    ALTER TABLE [ReservedNames] ADD [ForfeitedDeposit] decimal(12,2) NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014124513_AuctionGuaranteesIcoNames'
)
BEGIN
    ALTER TABLE [ReservedNames] ADD [ForfeitedFromId] uniqueidentifier NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014124513_AuctionGuaranteesIcoNames'
)
BEGIN
    ALTER TABLE [ReservedNames] ADD [ForfeitedFromName] nvarchar(400) NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014124513_AuctionGuaranteesIcoNames'
)
BEGIN
    ALTER TABLE [ReservedNames] ADD [ForfeitedPrice] decimal(12,2) NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014124513_AuctionGuaranteesIcoNames'
)
BEGIN
    ALTER TABLE [PlatformSettings] ADD [PaymentDeadlineHours] int NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014124513_AuctionGuaranteesIcoNames'
)
BEGIN
    ALTER TABLE [Invoices] ADD [CancelledAt] datetimeoffset NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014124513_AuctionGuaranteesIcoNames'
)
BEGIN
    ALTER TABLE [Invoices] ADD [DueAt] datetimeoffset NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014124513_AuctionGuaranteesIcoNames'
)
BEGIN
    ALTER TABLE [Auctions] ADD [IcoReservedId] uniqueidentifier NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014124513_AuctionGuaranteesIcoNames'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20261014124513_AuctionGuaranteesIcoNames', N'10.0.13');
END;

COMMIT;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014131311_LegacyImport'
)
BEGIN
    ALTER TABLE [Auctions] ADD [InvestorId] uniqueidentifier NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014131311_LegacyImport'
)
BEGIN
    ALTER TABLE [Auctions] ADD [InvestorSharePercent] int NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014131311_LegacyImport'
)
BEGIN
    CREATE TABLE [LegacyLinks] (
        [Kind] nvarchar(20) NOT NULL,
        [LegacyId] int NOT NULL,
        [NewId] uniqueidentifier NOT NULL,
        [ImportedAt] datetimeoffset NOT NULL,
        CONSTRAINT [PK_LegacyLinks] PRIMARY KEY ([Kind], [LegacyId])
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014131311_LegacyImport'
)
BEGIN
    CREATE INDEX [IX_LegacyLinks_NewId] ON [LegacyLinks] ([NewId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014131311_LegacyImport'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20261014131311_LegacyImport', N'10.0.13');
END;

COMMIT;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014153451_NameTransfers'
)
BEGIN
    CREATE SEQUENCE [TransferNo] AS int START WITH 1001 INCREMENT BY 1 NO CYCLE;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014153451_NameTransfers'
)
BEGIN
    ALTER TABLE [PlatformSettings] ADD [TransferFee] decimal(12,2) NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014153451_NameTransfers'
)
BEGIN
    CREATE TABLE [Transfers] (
        [Id] uniqueidentifier NOT NULL,
        [Number] nvarchar(20) NOT NULL,
        [ReservedId] uniqueidentifier NOT NULL,
        [Name] nvarchar(150) NOT NULL,
        [Type] nvarchar(400) NOT NULL,
        [FromId] uniqueidentifier NOT NULL,
        [FromName] nvarchar(120) NOT NULL,
        [ToId] uniqueidentifier NOT NULL,
        [ToName] nvarchar(120) NOT NULL,
        [Reason] nvarchar(20) NOT NULL,
        [Note] nvarchar(500) NULL,
        [Fee] decimal(12,2) NOT NULL,
        [Status] nvarchar(20) NOT NULL,
        [CreatedAt] datetimeoffset NOT NULL,
        [RespondedAt] datetimeoffset NULL,
        [ReviewedAt] datetimeoffset NULL,
        [ReviewerId] uniqueidentifier NULL,
        [ReviewerName] nvarchar(400) NULL,
        [ReviewNote] nvarchar(500) NULL,
        [CompletedAt] datetimeoffset NULL,
        [CancelledAt] datetimeoffset NULL,
        CONSTRAINT [PK_Transfers] PRIMARY KEY ([Id])
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014153451_NameTransfers'
)
BEGIN
    CREATE INDEX [IX_Transfers_FromId] ON [Transfers] ([FromId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014153451_NameTransfers'
)
BEGIN
    CREATE UNIQUE INDEX [IX_Transfers_Number] ON [Transfers] ([Number]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014153451_NameTransfers'
)
BEGIN
    CREATE INDEX [IX_Transfers_ReservedId] ON [Transfers] ([ReservedId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014153451_NameTransfers'
)
BEGIN
    CREATE INDEX [IX_Transfers_Status] ON [Transfers] ([Status]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014153451_NameTransfers'
)
BEGIN
    CREATE INDEX [IX_Transfers_ToId] ON [Transfers] ([ToId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014153451_NameTransfers'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20261014153451_NameTransfers', N'10.0.13');
END;

COMMIT;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014154015_CardOnlyPayments'
)
BEGIN
    ALTER TABLE [Transfers] ADD [FeePaidAt] datetimeoffset NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014154015_CardOnlyPayments'
)
BEGIN
    ALTER TABLE [Payments] ADD [UsedAt] datetimeoffset NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014154015_CardOnlyPayments'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20261014154015_CardOnlyPayments', N'10.0.13');
END;

COMMIT;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014154819_Payouts'
)
BEGIN
    ALTER TABLE [Withdrawals] ADD [PayoutError] nvarchar(400) NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014154819_Payouts'
)
BEGIN
    ALTER TABLE [Withdrawals] ADD [PayoutProvider] nvarchar(400) NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014154819_Payouts'
)
BEGIN
    ALTER TABLE [Withdrawals] ADD [PayoutRef] nvarchar(400) NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014154819_Payouts'
)
BEGIN
    ALTER TABLE [Withdrawals] ADD [PayoutSentAt] datetimeoffset NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014154819_Payouts'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20261014154819_Payouts', N'10.0.13');
END;

COMMIT;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014155625_NameLogos'
)
BEGIN
    ALTER TABLE [ReservedNames] ADD [LogoAt] datetimeoffset NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014155625_NameLogos'
)
BEGIN
    CREATE TABLE [Logos] (
        [Id] uniqueidentifier NOT NULL,
        [ReservedId] uniqueidentifier NOT NULL,
        [OwnerId] uniqueidentifier NOT NULL,
        [Name] nvarchar(150) NOT NULL,
        [FileName] nvarchar(120) NOT NULL,
        [ContentType] nvarchar(40) NOT NULL,
        [Bytes] varbinary(max) NOT NULL,
        [Status] nvarchar(20) NOT NULL,
        [RejectReason] nvarchar(300) NULL,
        [UploadedAt] datetimeoffset NOT NULL,
        [ReviewedAt] datetimeoffset NULL,
        [ReviewedBy] nvarchar(120) NULL,
        CONSTRAINT [PK_Logos] PRIMARY KEY ([Id])
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014155625_NameLogos'
)
BEGIN
    CREATE UNIQUE INDEX [IX_Logos_ReservedId] ON [Logos] ([ReservedId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014155625_NameLogos'
)
BEGIN
    CREATE INDEX [IX_Logos_Status] ON [Logos] ([Status]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014155625_NameLogos'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20261014155625_NameLogos', N'10.0.13');
END;

COMMIT;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014162829_ServiceStates'
)
BEGIN
    ALTER TABLE [PlatformSettings] ADD [ComingSoon] nvarchar(120) NOT NULL DEFAULT N'';
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014162829_ServiceStates'
)
BEGIN
    ALTER TABLE [PlatformSettings] ADD [TransferClosedNote] nvarchar(300) NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014162829_ServiceStates'
)
BEGIN
    ALTER TABLE [PlatformSettings] ADD [TransferOpen] bit NOT NULL DEFAULT CAST(1 AS bit);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014162829_ServiceStates'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20261014162829_ServiceStates', N'10.0.13');
END;

COMMIT;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014163310_ServicePrices'
)
BEGIN
    ALTER TABLE [PlatformSettings] ADD [CompoundFee] decimal(12,2) NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014163310_ServicePrices'
)
BEGIN
    ALTER TABLE [PlatformSettings] ADD [InstantCommission] decimal(12,2) NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014163310_ServicePrices'
)
BEGIN
    ALTER TABLE [PlatformSettings] ADD [InvestFee] decimal(12,2) NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014163310_ServicePrices'
)
BEGIN
    ALTER TABLE [PlatformSettings] ADD [ResaleCommission] decimal(12,2) NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014163310_ServicePrices'
)
BEGIN
    ALTER TABLE [PlatformSettings] ADD [ServiceTextsJson] nvarchar(max) NOT NULL DEFAULT N'{}';
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014163310_ServicePrices'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20261014163310_ServicePrices', N'10.0.13');
END;

COMMIT;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014172937_HyperPay'
)
BEGIN
    ALTER TABLE [Payments] ADD [CallbackUrl] nvarchar(1000) NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014172937_HyperPay'
)
BEGIN
    ALTER TABLE [Payments] ADD [Integrity] nvarchar(200) NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014172937_HyperPay'
)
BEGIN
    ALTER TABLE [Payments] ADD [Method] nvarchar(16) NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014172937_HyperPay'
)
BEGIN
    ALTER TABLE [Payments] ADD [ResultCode] nvarchar(40) NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014172937_HyperPay'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20261014172937_HyperPay', N'10.0.13');
END;

COMMIT;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014174831_PaymentRequests'
)
BEGIN
    CREATE SEQUENCE [PayRequestNo] AS int START WITH 1 INCREMENT BY 1 NO CYCLE;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014174831_PaymentRequests'
)
BEGIN
    ALTER TABLE [Invoices] ADD [RequestNumber] nvarchar(400) NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014174831_PaymentRequests'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20261014174831_PaymentRequests', N'10.0.13');
END;

COMMIT;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014194643_AuctionSettingsAndCamels'
)
BEGIN
    ALTER TABLE [PlatformSettings] ADD [AuctionDays] int NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014194643_AuctionSettingsAndCamels'
)
BEGIN
    ALTER TABLE [PlatformSettings] ADD [ManqiyaOpeningPrice] decimal(12,2) NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014194643_AuctionSettingsAndCamels'
)
BEGIN
    ALTER TABLE [PlatformSettings] ADD [MinIncrement] decimal(12,2) NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014194643_AuctionSettingsAndCamels'
)
BEGIN
    ALTER TABLE [PlatformSettings] ADD [OpeningPrice] decimal(12,2) NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014194643_AuctionSettingsAndCamels'
)
BEGIN
    CREATE TABLE [OwnedCamels] (
        [Id] uniqueidentifier NOT NULL,
        [UserId] uniqueidentifier NOT NULL,
        [ExternalId] nvarchar(64) NULL,
        [Name] nvarchar(120) NULL,
        [ChipNumbers] nvarchar(200) NOT NULL DEFAULT N'',
        [Sex] nvarchar(10) NULL,
        [Color] nvarchar(60) NULL,
        [Type] nvarchar(80) NULL,
        [Age] nvarchar(40) NULL,
        [Status] nvarchar(60) NULL,
        [ReservedId] uniqueidentifier NULL,
        [LinkedAt] datetimeoffset NULL,
        [SyncedAt] datetimeoffset NULL,
        [CreatedAt] datetimeoffset NOT NULL,
        CONSTRAINT [PK_OwnedCamels] PRIMARY KEY ([Id]),
        CONSTRAINT [FK_OwnedCamels_Users_UserId] FOREIGN KEY ([UserId]) REFERENCES [Users] ([Id]) ON DELETE CASCADE
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014194643_AuctionSettingsAndCamels'
)
BEGIN
    CREATE INDEX [IX_OwnedCamels_ExternalId] ON [OwnedCamels] ([ExternalId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014194643_AuctionSettingsAndCamels'
)
BEGIN
    CREATE INDEX [IX_OwnedCamels_UserId] ON [OwnedCamels] ([UserId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014194643_AuctionSettingsAndCamels'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20261014194643_AuctionSettingsAndCamels', N'10.0.13');
END;

COMMIT;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014202341_ViolationsFestivalsCamelLinks'
)
BEGIN
    CREATE SEQUENCE [ViolationNo] AS int START WITH 1 INCREMENT BY 1 NO CYCLE;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014202341_ViolationsFestivalsCamelLinks'
)
BEGIN
    CREATE TABLE [Festivals] (
        [Id] uniqueidentifier NOT NULL,
        [Name] nvarchar(150) NOT NULL,
        [NameEn] nvarchar(150) NULL,
        [Year] int NULL,
        [StartsOn] date NULL,
        [EndsOn] date NULL,
        [Active] bit NOT NULL,
        [CreatedAt] datetimeoffset NOT NULL,
        CONSTRAINT [PK_Festivals] PRIMARY KEY ([Id])
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014202341_ViolationsFestivalsCamelLinks'
)
BEGIN
    CREATE TABLE [ViolationTypes] (
        [Id] uniqueidentifier NOT NULL,
        [Name] nvarchar(100) NOT NULL,
        [NameEn] nvarchar(100) NULL,
        [Amount] decimal(12,2) NOT NULL,
        [Active] bit NOT NULL,
        [AllowsNameResolution] bit NOT NULL,
        [CreatedAt] datetimeoffset NOT NULL,
        CONSTRAINT [PK_ViolationTypes] PRIMARY KEY ([Id])
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014202341_ViolationsFestivalsCamelLinks'
)
BEGIN
    CREATE TABLE [Violations] (
        [Id] uniqueidentifier NOT NULL,
        [Number] nvarchar(20) NOT NULL,
        [UserId] uniqueidentifier NOT NULL,
        [TypeId] uniqueidentifier NOT NULL,
        [TypeName] nvarchar(100) NOT NULL,
        [Amount] decimal(12,2) NOT NULL,
        [Description] nvarchar(2000) NOT NULL,
        [FestivalId] uniqueidentifier NULL,
        [FestivalName] nvarchar(150) NULL,
        [CamelChip] nvarchar(40) NULL,
        [AttachmentName] nvarchar(120) NULL,
        [AttachmentType] nvarchar(40) NULL,
        [AttachmentBytes] varbinary(max) NULL,
        [Status] nvarchar(20) NOT NULL,
        [IssuedById] uniqueidentifier NOT NULL,
        [IssuedByName] nvarchar(120) NOT NULL,
        [IssuedAt] datetimeoffset NOT NULL,
        [PaidAt] datetimeoffset NULL,
        [PaymentId] uniqueidentifier NULL,
        [CancelledAt] datetimeoffset NULL,
        [CancelReason] nvarchar(500) NULL,
        [CancelledByName] nvarchar(120) NULL,
        [Resolution] nvarchar(20) NULL,
        [ResolvedAt] datetimeoffset NULL,
        [ResolvedByName] nvarchar(120) NULL,
        [ResolutionNote] nvarchar(500) NULL,
        CONSTRAINT [PK_Violations] PRIMARY KEY ([Id]),
        CONSTRAINT [FK_Violations_Festivals_FestivalId] FOREIGN KEY ([FestivalId]) REFERENCES [Festivals] ([Id]) ON DELETE NO ACTION,
        CONSTRAINT [FK_Violations_Users_UserId] FOREIGN KEY ([UserId]) REFERENCES [Users] ([Id]) ON DELETE NO ACTION,
        CONSTRAINT [FK_Violations_ViolationTypes_TypeId] FOREIGN KEY ([TypeId]) REFERENCES [ViolationTypes] ([Id]) ON DELETE NO ACTION
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014202341_ViolationsFestivalsCamelLinks'
)
BEGIN
    CREATE INDEX [IX_OwnedCamels_ReservedId] ON [OwnedCamels] ([ReservedId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014202341_ViolationsFestivalsCamelLinks'
)
BEGIN
    CREATE UNIQUE INDEX [IX_Festivals_Name] ON [Festivals] ([Name]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014202341_ViolationsFestivalsCamelLinks'
)
BEGIN
    CREATE INDEX [IX_Violations_FestivalId] ON [Violations] ([FestivalId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014202341_ViolationsFestivalsCamelLinks'
)
BEGIN
    CREATE UNIQUE INDEX [IX_Violations_Number] ON [Violations] ([Number]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014202341_ViolationsFestivalsCamelLinks'
)
BEGIN
    CREATE INDEX [IX_Violations_Status_IssuedAt] ON [Violations] ([Status], [IssuedAt]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014202341_ViolationsFestivalsCamelLinks'
)
BEGIN
    CREATE INDEX [IX_Violations_TypeId] ON [Violations] ([TypeId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014202341_ViolationsFestivalsCamelLinks'
)
BEGIN
    CREATE INDEX [IX_Violations_UserId_IssuedAt] ON [Violations] ([UserId], [IssuedAt]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014202341_ViolationsFestivalsCamelLinks'
)
BEGIN
    CREATE UNIQUE INDEX [IX_ViolationTypes_Name] ON [ViolationTypes] ([Name]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261014202341_ViolationsFestivalsCamelLinks'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20261014202341_ViolationsFestivalsCamelLinks', N'10.0.13');
END;

COMMIT;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261015081214_Exemptions'
)
BEGIN
    CREATE SEQUENCE [ExemptionNo] AS int START WITH 1 INCREMENT BY 1 NO CYCLE;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261015081214_Exemptions'
)
BEGIN
    CREATE TABLE [Exemptions] (
        [Id] uniqueidentifier NOT NULL,
        [Number] nvarchar(20) NOT NULL,
        [UserId] uniqueidentifier NOT NULL,
        [CamelChip] nvarchar(40) NOT NULL,
        [CamelType] nvarchar(20) NOT NULL,
        [FestivalId] uniqueidentifier NULL,
        [FestivalName] nvarchar(150) NOT NULL,
        [Race] nvarchar(150) NULL,
        [OwnerNote] nvarchar(500) NULL,
        [Status] nvarchar(20) NOT NULL,
        [CreatedAt] datetimeoffset NOT NULL,
        [Amount] decimal(12,2) NULL,
        [StaffNote] nvarchar(500) NULL,
        [PricedAt] datetimeoffset NULL,
        [PricedById] uniqueidentifier NULL,
        [PricedByName] nvarchar(120) NULL,
        [RejectedAt] datetimeoffset NULL,
        [RejectReason] nvarchar(500) NULL,
        [RejectedByName] nvarchar(120) NULL,
        [CancelledAt] datetimeoffset NULL,
        [PaidAt] datetimeoffset NULL,
        [PaymentId] uniqueidentifier NULL,
        [OwnerNameAr] nvarchar(120) NULL,
        [OwnerNameEn] nvarchar(120) NULL,
        [NationalId] nvarchar(20) NULL,
        [IssuedAt] datetimeoffset NULL,
        [Signature] nvarchar(40) NULL,
        [RevokedAt] datetimeoffset NULL,
        [RevokedByName] nvarchar(120) NULL,
        [RevokeReason] nvarchar(500) NULL,
        CONSTRAINT [PK_Exemptions] PRIMARY KEY ([Id]),
        CONSTRAINT [FK_Exemptions_Festivals_FestivalId] FOREIGN KEY ([FestivalId]) REFERENCES [Festivals] ([Id]) ON DELETE NO ACTION,
        CONSTRAINT [FK_Exemptions_Users_UserId] FOREIGN KEY ([UserId]) REFERENCES [Users] ([Id]) ON DELETE NO ACTION
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261015081214_Exemptions'
)
BEGIN
    CREATE INDEX [IX_Exemptions_CamelChip_FestivalId] ON [Exemptions] ([CamelChip], [FestivalId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261015081214_Exemptions'
)
BEGIN
    CREATE INDEX [IX_Exemptions_FestivalId] ON [Exemptions] ([FestivalId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261015081214_Exemptions'
)
BEGIN
    CREATE UNIQUE INDEX [IX_Exemptions_Number] ON [Exemptions] ([Number]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261015081214_Exemptions'
)
BEGIN
    CREATE INDEX [IX_Exemptions_Status_CreatedAt] ON [Exemptions] ([Status], [CreatedAt]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261015081214_Exemptions'
)
BEGIN
    CREATE INDEX [IX_Exemptions_UserId_CreatedAt] ON [Exemptions] ([UserId], [CreatedAt]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261015081214_Exemptions'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20261015081214_Exemptions', N'10.0.13');
END;

COMMIT;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261015110256_Bans'
)
BEGIN
    CREATE TABLE [Bans] (
        [Id] uniqueidentifier NOT NULL,
        [UserId] uniqueidentifier NULL,
        [NationalId] nvarchar(20) NULL,
        [Name] nvarchar(150) NOT NULL,
        [Reason] nvarchar(500) NOT NULL,
        [StartsOn] date NOT NULL,
        [EndsOn] date NULL,
        [Source] nvarchar(30) NOT NULL,
        [CreatedAt] datetimeoffset NOT NULL,
        [CreatedByName] nvarchar(120) NOT NULL,
        [LiftedAt] datetimeoffset NULL,
        [LiftedByName] nvarchar(120) NULL,
        [LiftReason] nvarchar(500) NULL,
        CONSTRAINT [PK_Bans] PRIMARY KEY ([Id]),
        CONSTRAINT [FK_Bans_Users_UserId] FOREIGN KEY ([UserId]) REFERENCES [Users] ([Id]) ON DELETE NO ACTION
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261015110256_Bans'
)
BEGIN
    CREATE INDEX [IX_Bans_CreatedAt] ON [Bans] ([CreatedAt]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261015110256_Bans'
)
BEGIN
    CREATE INDEX [IX_Bans_NationalId] ON [Bans] ([NationalId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261015110256_Bans'
)
BEGIN
    CREATE INDEX [IX_Bans_UserId] ON [Bans] ([UserId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261015110256_Bans'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20261015110256_Bans', N'10.0.13');
END;

COMMIT;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261224090000_AccountDeletionTermsAndRatePrecision'
)
BEGIN
    ALTER TABLE [Users] ADD [DeletedAt] datetimeoffset NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261224090000_AccountDeletionTermsAndRatePrecision'
)
BEGIN
    ALTER TABLE [Requests] ADD [TermsAcceptedAt] datetimeoffset NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261224090000_AccountDeletionTermsAndRatePrecision'
)
BEGIN
    DECLARE @var_r1 nvarchar(max);
    SELECT @var_r1 = QUOTENAME([d].[name])
    FROM [sys].[default_constraints] [d]
    INNER JOIN [sys].[columns] [c] ON [d].[parent_column_id] = [c].[column_id] AND [d].[parent_object_id] = [c].[object_id]
    WHERE ([d].[parent_object_id] = OBJECT_ID(N'[Listings]') AND [c].[name] = N'CommissionRate');
    IF @var_r1 IS NOT NULL EXEC(N'ALTER TABLE [Listings] DROP CONSTRAINT ' + @var_r1 + ';');
    ALTER TABLE [Listings] ALTER COLUMN [CommissionRate] decimal(5,4) NOT NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261224090000_AccountDeletionTermsAndRatePrecision'
)
BEGIN
    DECLARE @var_r2 nvarchar(max);
    SELECT @var_r2 = QUOTENAME([d].[name])
    FROM [sys].[default_constraints] [d]
    INNER JOIN [sys].[columns] [c] ON [d].[parent_column_id] = [c].[column_id] AND [d].[parent_object_id] = [c].[object_id]
    WHERE ([d].[parent_object_id] = OBJECT_ID(N'[PlatformSettings]') AND [c].[name] = N'ResaleCommission');
    IF @var_r2 IS NOT NULL EXEC(N'ALTER TABLE [PlatformSettings] DROP CONSTRAINT ' + @var_r2 + ';');
    ALTER TABLE [PlatformSettings] ALTER COLUMN [ResaleCommission] decimal(5,4) NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261224090000_AccountDeletionTermsAndRatePrecision'
)
BEGIN
    DECLARE @var_r3 nvarchar(max);
    SELECT @var_r3 = QUOTENAME([d].[name])
    FROM [sys].[default_constraints] [d]
    INNER JOIN [sys].[columns] [c] ON [d].[parent_column_id] = [c].[column_id] AND [d].[parent_object_id] = [c].[object_id]
    WHERE ([d].[parent_object_id] = OBJECT_ID(N'[PlatformSettings]') AND [c].[name] = N'InstantCommission');
    IF @var_r3 IS NOT NULL EXEC(N'ALTER TABLE [PlatformSettings] DROP CONSTRAINT ' + @var_r3 + ';');
    ALTER TABLE [PlatformSettings] ALTER COLUMN [InstantCommission] decimal(5,4) NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261224090000_AccountDeletionTermsAndRatePrecision'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20261224090000_AccountDeletionTermsAndRatePrecision', N'10.0.13');
END;

COMMIT;
GO


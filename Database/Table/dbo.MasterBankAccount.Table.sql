USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[MasterBankAccount]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[MasterBankAccount](
	[MasterBankAccountID] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[BankAccountTypeID] [int] NULL,
	[BankName] [varchar](50) NOT NULL,
	[BranchNumber] [varchar](50) NULL,
	[BranchName] [varchar](50) NOT NULL,
	[AccountNumber] [varchar](50) NULL,
	[AccountHolder] [varchar](500) NULL,
	[IsPreferredAccount] [bit] NOT NULL,
	[ActiveStartDate] [datetime] NOT NULL,
	[ActiveEndDate] [datetime] NULL,
	[IsActive] [bit] NOT NULL,
	[CreatedUserID] [int] NOT NULL,
	[CreatedDate] [datetime] NOT NULL,
	[EditUserID] [int] NOT NULL,
	[EditDate] [datetime] NOT NULL,
	[BankVerificationResponseID] [int] NULL,
	[BankVerificationStatusID] [int] NULL,
	[BankVerificationDate] [datetime] NULL,
	[BankID] [int] NULL,
	[IsForeignBankAccount] [bit] NOT NULL,
	[AddressLine1] [varchar](50) NULL,
	[AddressLine2] [varchar](250) NULL,
	[CountryID] [int] NULL,
	[PostalCode] [varchar](20) NULL,
	[FirstName] [nvarchar](35) NULL,
	[Initials] [varchar](8) NULL,
	[LastName] [varchar](60) NULL,
	[Title] [varchar](6) NULL,
	[IsIdentifierLinkedAtBank] [bit] NULL,
	[IsSharedFundingAccount] [bit] NULL,
	[BankVerificationStatusID2] [int] NOT NULL,
	[IsPersonalAccount] [bit] NULL,
	[IsSIImport] [bit] NULL,
	[BankAccountStateID] [int] NOT NULL,
	[SendPriotiryVerification] [bit] NULL,
 CONSTRAINT [PK_BankAccountMaster] PRIMARY KEY CLUSTERED 
(
	[MasterBankAccountID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Index [INDEX_MasterBankAccount]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [INDEX_MasterBankAccount] ON [dbo].[MasterBankAccount]
(
	[MasterBankAccountID] ASC,
	[IsActive] ASC,
	[BankVerificationStatusID] ASC,
	[BankAccountTypeID] ASC
)
INCLUDE([BankName],[BranchNumber],[BranchName],[AccountNumber],[AccountHolder],[IsPreferredAccount],[ActiveStartDate],[IsIdentifierLinkedAtBank]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [ix_BankVerificationStatusID_IsForeignBankAccountBankVerificationStatusID2_Includes]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [ix_BankVerificationStatusID_IsForeignBankAccountBankVerificationStatusID2_Includes] ON [dbo].[MasterBankAccount]
(
	[BankVerificationStatusID] ASC,
	[IsForeignBankAccount] ASC,
	[BankVerificationStatusID2] ASC
)
INCLUDE([AccountHolder],[AccountNumber],[BankAccountTypeID],[BranchName],[BranchNumber],[FirstName],[Initials],[IsActive],[IsIdentifierLinkedAtBank],[IsPreferredAccount],[IsSIImport],[LastName],[MasterBankAccountID],[Title]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [ix_MasterBankAccount_20230714_BA9A]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [ix_MasterBankAccount_20230714_BA9A] ON [dbo].[MasterBankAccount]
(
	[AccountNumber] ASC,
	[IsActive] ASC,
	[BankID] ASC,
	[IsSIImport] ASC,
	[MasterBankAccountID] ASC,
	[BankVerificationStatusID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [ix_MasterBankAccount_20230714_FCA7]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [ix_MasterBankAccount_20230714_FCA7] ON [dbo].[MasterBankAccount]
(
	[AccountNumber] ASC,
	[IsActive] ASC,
	[BankID] ASC,
	[MasterBankAccountID] ASC,
	[BankVerificationStatusID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [IX_MasterBankAccount_BankID_BankVerificationStatusID]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [IX_MasterBankAccount_BankID_BankVerificationStatusID] ON [dbo].[MasterBankAccount]
(
	[BankID] ASC,
	[BankVerificationStatusID] ASC
)
INCLUDE([IsActive]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 80, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [IX_MasterBankAccount_BankName_BankVerificationStatusID]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [IX_MasterBankAccount_BankName_BankVerificationStatusID] ON [dbo].[MasterBankAccount]
(
	[BankName] ASC,
	[BankVerificationStatusID] ASC
)
INCLUDE([CreatedDate]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 80, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [IX_MasterBankAccount_BankVerificationStatusID]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [IX_MasterBankAccount_BankVerificationStatusID] ON [dbo].[MasterBankAccount]
(
	[BankVerificationStatusID] ASC
)
INCLUDE([AccountHolder],[IsPreferredAccount],[IsActive],[EditDate],[FirstName],[Initials],[LastName],[Title],[IsIdentifierLinkedAtBank],[BankVerificationStatusID2],[IsPersonalAccount]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 80, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [IX_MasterBankAccount_IsActive_BankVerificationStatusID]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [IX_MasterBankAccount_IsActive_BankVerificationStatusID] ON [dbo].[MasterBankAccount]
(
	[IsActive] ASC,
	[BankVerificationStatusID] ASC
)
INCLUDE([BankName],[AccountHolder],[IsPreferredAccount],[EditDate],[FirstName],[Initials],[LastName],[Title],[IsIdentifierLinkedAtBank]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 80, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [IX_MasterBankAccount_IsActive_BankVerificationStatusID_2]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [IX_MasterBankAccount_IsActive_BankVerificationStatusID_2] ON [dbo].[MasterBankAccount]
(
	[IsActive] ASC,
	[BankVerificationStatusID] ASC
)
INCLUDE([IsPreferredAccount],[EditUserID],[EditDate],[BankVerificationStatusID2]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 80, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [IX_MasterBankAccount_IsActive_BankVerificationStatusID_3]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [IX_MasterBankAccount_IsActive_BankVerificationStatusID_3] ON [dbo].[MasterBankAccount]
(
	[IsActive] ASC,
	[BankVerificationStatusID] ASC
)
INCLUDE([IsPreferredAccount]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 80, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [IX_MasterBankAccount_IsActive_BankVerificationStatusID_IsForeignBankAccount]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [IX_MasterBankAccount_IsActive_BankVerificationStatusID_IsForeignBankAccount] ON [dbo].[MasterBankAccount]
(
	[IsActive] ASC,
	[BankVerificationStatusID] ASC,
	[IsForeignBankAccount] ASC
)
INCLUDE([BankAccountTypeID],[EditDate]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 80, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [IX_MasterBankAccount_IsActive_IsForeignBankAccount]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [IX_MasterBankAccount_IsActive_IsForeignBankAccount] ON [dbo].[MasterBankAccount]
(
	[IsActive] ASC,
	[IsForeignBankAccount] ASC
)
INCLUDE([BankAccountTypeID],[EditDate],[BankVerificationStatusID]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 80, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [IX_MasterBankAccount_IsSIImport]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [IX_MasterBankAccount_IsSIImport] ON [dbo].[MasterBankAccount]
(
	[IsSIImport] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 80, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
ALTER TABLE [dbo].[MasterBankAccount] ADD  DEFAULT ((0)) FOR [IsForeignBankAccount]
GO
ALTER TABLE [dbo].[MasterBankAccount] ADD  DEFAULT ((0)) FOR [IsSharedFundingAccount]
GO
ALTER TABLE [dbo].[MasterBankAccount] ADD  DEFAULT ((0)) FOR [BankVerificationStatusID2]
GO
ALTER TABLE [dbo].[MasterBankAccount] ADD  DEFAULT ((0)) FOR [IsPersonalAccount]
GO
ALTER TABLE [dbo].[MasterBankAccount] ADD  DEFAULT ((0)) FOR [IsSIImport]
GO
ALTER TABLE [dbo].[MasterBankAccount] ADD  DEFAULT ((0)) FOR [BankAccountStateID]
GO

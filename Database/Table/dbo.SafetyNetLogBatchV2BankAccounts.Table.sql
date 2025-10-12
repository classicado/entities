USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[SafetyNetLogBatchV2BankAccounts]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[SafetyNetLogBatchV2BankAccounts](
	[SafetyNetLogBatchV2BankAccountID] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[SafetyNetLogBatchV2SupplierID] [int] NOT NULL,
	[Lineidentifier] [varchar](max) NULL,
	[MasterBankID] [int] NOT NULL,
	[BankCode] [varchar](max) NULL,
	[BranchName] [varchar](max) NULL,
	[BankBranchNumber] [varchar](max) NULL,
	[BankAccountType] [varchar](max) NULL,
	[BankAccountNumber] [varchar](max) NULL,
	[BankAccountStatus] [varchar](max) NULL,
	[ReasonCode] [varchar](max) NULL,
	[Verified] [bit] NULL,
	[Processed] [bit] NULL,
	[UtilityMessage] [varchar](max) NULL,
 CONSTRAINT [PK_SafetyNetLogBatchV2BankAccounts] PRIMARY KEY CLUSTERED 
(
	[SafetyNetLogBatchV2BankAccountID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Index [IX_SafetyNetLogBatchV2BankAccounts]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [IX_SafetyNetLogBatchV2BankAccounts] ON [dbo].[SafetyNetLogBatchV2BankAccounts]
(
	[SafetyNetLogBatchV2SupplierID] ASC
)
INCLUDE([MasterBankID],[BankAccountStatus],[ReasonCode]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [SafetyNetLogBatchV2BankAccounts_MasterBankID]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [SafetyNetLogBatchV2BankAccounts_MasterBankID] ON [dbo].[SafetyNetLogBatchV2BankAccounts]
(
	[MasterBankID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
ALTER TABLE [dbo].[SafetyNetLogBatchV2BankAccounts] ADD  CONSTRAINT [DF_SafetyNetLogBatchV2BankAccounts_Processed]  DEFAULT ((0)) FOR [Processed]
GO

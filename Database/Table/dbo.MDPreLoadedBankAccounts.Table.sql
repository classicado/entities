USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[MDPreLoadedBankAccounts]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[MDPreLoadedBankAccounts](
	[PreLoadedBankAccountID] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[IDNumber] [varchar](50) NOT NULL,
	[OoSNumber] [varchar](36) NOT NULL,
	[OoSType] [varchar](15) NOT NULL,
	[IsVerified] [bit] NOT NULL,
	[Title] [varchar](6) NOT NULL,
	[Initials] [varchar](8) NOT NULL,
	[FirstName] [varchar](35) NOT NULL,
	[LastNameCompanyName] [varchar](60) NOT NULL,
	[BankCode] [varchar](6) NOT NULL,
	[BranchName] [varchar](32) NOT NULL,
	[BranchNumber] [varchar](6) NOT NULL,
	[AccountType] [varchar](6) NOT NULL,
	[AccountNumber] [varchar](15) NOT NULL,
	[AccountStatus] [varchar](5) NOT NULL,
	[ReasonCode] [varchar](8) NOT NULL,
	[CreatedDate] [datetime] NOT NULL,
	[EditDate] [datetime] NOT NULL,
	[BankVerificationStatusID] [int] NOT NULL,
	[BankVerificationStatusID2] [int] NOT NULL,
 CONSTRAINT [PK_MDPreLoadedBankAccounts] PRIMARY KEY CLUSTERED 
(
	[PreLoadedBankAccountID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
ALTER TABLE [dbo].[MDPreLoadedBankAccounts] ADD  CONSTRAINT [DF_MDPreLoadedBankAccounts_BankVerificationStatusID2]  DEFAULT ((0)) FOR [BankVerificationStatusID]
GO
ALTER TABLE [dbo].[MDPreLoadedBankAccounts] ADD  DEFAULT ((0)) FOR [BankVerificationStatusID2]
GO

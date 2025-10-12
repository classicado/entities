USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[MasterBankAccountLog]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[MasterBankAccountLog](
	[MasterBankAccountLogID] [int] IDENTITY(1,1) NOT NULL,
	[CreatedUserLogId] [int] NOT NULL,
	[MasterBankAccountID] [int] NOT NULL,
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
	[BankVerificationStatusID] [int] NULL,
	[BankVerificationResponseID] [int] NULL,
	[BankVerificationDate] [datetime] NULL,
	[BankID] [int] NULL,
	[IsForeignBankAccount] [bit] NOT NULL,
	[AddressLine1] [varchar](50) NULL,
	[AddressLine2] [varchar](250) NULL,
	[CountryID] [int] NULL,
	[PostalCode] [varchar](20) NULL,
	[Title] [varchar](6) NULL,
	[Initials] [varchar](8) NULL,
	[FirstName] [nvarchar](35) NULL,
	[LastName] [varchar](60) NULL,
	[IsIdentifierLinkedAtBank] [bit] NULL,
	[IsSharedFundingAccount] [bit] NULL,
	[IsSIImport] [bit] NULL,
	[BankVerificationStatusID2] [int] NOT NULL,
	[IsPersonalAccount] [bit] NULL,
	[BankAccountStateID] [int] NOT NULL,
	[SendPriotiryVerification] [bit] NULL,
 CONSTRAINT [PK_BankAccountMasterLog] PRIMARY KEY CLUSTERED 
(
	[MasterBankAccountLogID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
ALTER TABLE [dbo].[MasterBankAccountLog] ADD  DEFAULT ((0)) FOR [IsForeignBankAccount]
GO
ALTER TABLE [dbo].[MasterBankAccountLog] ADD  CONSTRAINT [DF_MasterBankAccountLog_IsSharedFundingAccount]  DEFAULT ((0)) FOR [IsSharedFundingAccount]
GO
ALTER TABLE [dbo].[MasterBankAccountLog] ADD  CONSTRAINT [DF_MasterBankAccountLog_IsSIImport]  DEFAULT ((0)) FOR [IsSIImport]
GO
ALTER TABLE [dbo].[MasterBankAccountLog] ADD  CONSTRAINT [DF_MasterBankAccountLog_BankVerificationStatusID2]  DEFAULT ((0)) FOR [BankVerificationStatusID2]
GO
ALTER TABLE [dbo].[MasterBankAccountLog] ADD  CONSTRAINT [DF_MasterBankAccountLog_IsPersonalAccount]  DEFAULT ((0)) FOR [IsPersonalAccount]
GO
ALTER TABLE [dbo].[MasterBankAccountLog] ADD  CONSTRAINT [DF_MasterBankAccountLog_BankAccountStateID]  DEFAULT ((0)) FOR [BankAccountStateID]
GO

USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[SafetyNetLogBatchV1Upload]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[SafetyNetLogBatchV1Upload](
	[SafetyNetLogBatchV1UploadID] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[LogID] [int] NOT NULL,
	[SupplierNumber] [varchar](max) NOT NULL,
	[Title] [varchar](max) NULL,
	[Initials] [varchar](max) NULL,
	[FirstName] [varchar](max) NULL,
	[LastNameLegalName] [varchar](max) NOT NULL,
	[IDCompanyNumber] [varchar](max) NOT NULL,
	[VatNumber] [varchar](max) NULL,
	[TaxNumber] [varchar](max) NULL,
	[PhoneNumber] [varchar](max) NULL,
	[CellNumber] [varchar](max) NULL,
	[Email] [varchar](max) NULL,
	[MasterBankID] [int] NOT NULL,
	[BankCode] [varchar](max) NULL,
	[BranchName] [varchar](max) NULL,
	[BranchNumber] [varchar](max) NULL,
	[AccountType] [varchar](max) NULL,
	[AccountNumber] [varchar](max) NULL,
 CONSTRAINT [PK_SafetyNetLogBatchV1Upload] PRIMARY KEY CLUSTERED 
(
	[SafetyNetLogBatchV1UploadID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

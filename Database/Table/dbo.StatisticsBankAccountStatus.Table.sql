USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[StatisticsBankAccountStatus]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[StatisticsBankAccountStatus](
	[BankName] [varchar](50) NULL,
	[IsForeignBankAccount] [bit] NULL,
	[VerificationStatus] [nvarchar](50) NULL,
	[Count] [int] NULL,
	[Datetime] [datetime] NULL
) ON [PRIMARY]
GO

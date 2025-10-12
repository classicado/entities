USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[StatisticsBankAccountAge]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[StatisticsBankAccountAge](
	[BankName] [varchar](50) NULL,
	[Count] [int] NULL,
	[Age] [int] NULL,
	[DateTime] [datetime] NULL
) ON [PRIMARY]
GO

USE [CentralSupplierMaster_Prod]
GO
/****** Object:  UserDefinedTableType [dbo].[SupplierAwarding]    Script Date: 2025-10-12 12:09:39 PM ******/
CREATE TYPE [dbo].[SupplierAwarding] AS TABLE(
	[ResponceReceived] [bit] NULL,
	[AwardedTo] [bit] NULL,
	[SupplierNumber] [varchar](20) NULL,
	[DateEmailSentOnAwarded] [datetime] NULL,
	[PriceQuoted] [decimal](18, 2) NULL
)
GO

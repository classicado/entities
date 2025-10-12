USE [CentralSupplierMaster_Prod]
GO
/****** Object:  UserDefinedTableType [dbo].[GenericThreeColTable]    Script Date: 2025-10-12 12:09:39 PM ******/
CREATE TYPE [dbo].[GenericThreeColTable] AS TABLE(
	[ItemCode] [varchar](200) NULL,
	[ItemDescription] [varchar](200) NULL,
	[IsActive] [bit] NULL
)
GO

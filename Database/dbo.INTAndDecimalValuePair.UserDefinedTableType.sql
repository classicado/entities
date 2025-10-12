USE [CentralSupplierMaster_Prod]
GO
/****** Object:  UserDefinedTableType [dbo].[INTAndDecimalValuePair]    Script Date: 2025-10-12 12:09:39 PM ******/
CREATE TYPE [dbo].[INTAndDecimalValuePair] AS TABLE(
	[Id] [int] NULL,
	[val] [decimal](18, 2) NULL
)
GO

USE [CentralSupplierMaster_Prod]
GO
/****** Object:  UserDefinedTableType [dbo].[SystemConfigurationUDT]    Script Date: 2025-10-12 12:09:39 PM ******/
CREATE TYPE [dbo].[SystemConfigurationUDT] AS TABLE(
	[mkey] [nvarchar](250) NULL,
	[mvalue] [nvarchar](max) NULL
)
GO

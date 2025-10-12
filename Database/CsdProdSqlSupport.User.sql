USE [CentralSupplierMaster_Prod]
GO
/****** Object:  User [CsdProdSqlSupport]    Script Date: 2025-10-12 12:09:39 PM ******/
CREATE USER [CsdProdSqlSupport] FOR LOGIN [CsdProdSqlSupport] WITH DEFAULT_SCHEMA=[dbo]
GO
ALTER ROLE [db_datareader] ADD MEMBER [CsdProdSqlSupport]
GO
ALTER ROLE [db_datawriter] ADD MEMBER [CsdProdSqlSupport]
GO

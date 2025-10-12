USE [CentralSupplierMaster_Prod]
GO
/****** Object:  User [CSD\Prod_SQL_Read]    Script Date: 2025-10-12 12:09:39 PM ******/
CREATE USER [CSD\Prod_SQL_Read] FOR LOGIN [CSD\Prod_SQL_Read]
GO
ALTER ROLE [db_datareader] ADD MEMBER [CSD\Prod_SQL_Read]
GO

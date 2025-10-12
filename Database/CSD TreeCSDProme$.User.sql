USE [CentralSupplierMaster_Prod]
GO
/****** Object:  User [CSD\TreeCSDProme$]    Script Date: 2025-10-12 12:09:39 PM ******/
CREATE USER [CSD\TreeCSDProme$] FOR LOGIN [CSD\TreeCSDProme$] WITH DEFAULT_SCHEMA=[dbo]
GO
ALTER ROLE [db_datareader] ADD MEMBER [CSD\TreeCSDProme$]
GO

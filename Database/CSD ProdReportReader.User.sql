USE [CentralSupplierMaster_Prod]
GO
/****** Object:  User [CSD\ProdReportReader]    Script Date: 2025-10-12 12:09:39 PM ******/
CREATE USER [CSD\ProdReportReader] FOR LOGIN [CSD\ProdReportReader] WITH DEFAULT_SCHEMA=[dbo]
GO
ALTER ROLE [MStran_PAL_role] ADD MEMBER [CSD\ProdReportReader]
GO
ALTER ROLE [MSReplPAL_5_1] ADD MEMBER [CSD\ProdReportReader]
GO
ALTER ROLE [MSReplPAL_5_2] ADD MEMBER [CSD\ProdReportReader]
GO
ALTER ROLE [MSReplPAL_5_3] ADD MEMBER [CSD\ProdReportReader]
GO
ALTER ROLE [MSReplPAL_5_4] ADD MEMBER [CSD\ProdReportReader]
GO
ALTER ROLE [MSReplPAL_5_5] ADD MEMBER [CSD\ProdReportReader]
GO
ALTER ROLE [MSReplPAL_5_6] ADD MEMBER [CSD\ProdReportReader]
GO
ALTER ROLE [MSReplPAL_5_7] ADD MEMBER [CSD\ProdReportReader]
GO
ALTER ROLE [MSReplPAL_5_8] ADD MEMBER [CSD\ProdReportReader]
GO
ALTER ROLE [MSReplPAL_5_9] ADD MEMBER [CSD\ProdReportReader]
GO
ALTER ROLE [MSReplPAL_5_10] ADD MEMBER [CSD\ProdReportReader]
GO
ALTER ROLE [MSReplPAL_5_11] ADD MEMBER [CSD\ProdReportReader]
GO
ALTER ROLE [db_datareader] ADD MEMBER [CSD\ProdReportReader]
GO

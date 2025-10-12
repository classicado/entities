USE [CentralSupplierMaster_Prod]
GO
/****** Object:  User [csd\Prod_BI_ReportServer_User]    Script Date: 2025-10-12 12:09:39 PM ******/
CREATE USER [csd\Prod_BI_ReportServer_User] FOR LOGIN [CSD\Prod_BI_ReportServer_User]
GO
ALTER ROLE [MStran_PAL_role] ADD MEMBER [csd\Prod_BI_ReportServer_User]
GO
ALTER ROLE [MSReplPAL_5_13] ADD MEMBER [csd\Prod_BI_ReportServer_User]
GO
ALTER ROLE [MSReplPAL_5_1] ADD MEMBER [csd\Prod_BI_ReportServer_User]
GO
ALTER ROLE [MSReplPAL_5_2] ADD MEMBER [csd\Prod_BI_ReportServer_User]
GO
ALTER ROLE [MSReplPAL_5_3] ADD MEMBER [csd\Prod_BI_ReportServer_User]
GO
ALTER ROLE [MSReplPAL_5_4] ADD MEMBER [csd\Prod_BI_ReportServer_User]
GO
ALTER ROLE [MSReplPAL_5_5] ADD MEMBER [csd\Prod_BI_ReportServer_User]
GO
ALTER ROLE [MSReplPAL_5_6] ADD MEMBER [csd\Prod_BI_ReportServer_User]
GO
ALTER ROLE [MSReplPAL_5_7] ADD MEMBER [csd\Prod_BI_ReportServer_User]
GO
ALTER ROLE [MSReplPAL_5_8] ADD MEMBER [csd\Prod_BI_ReportServer_User]
GO
ALTER ROLE [MSReplPAL_5_9] ADD MEMBER [csd\Prod_BI_ReportServer_User]
GO
ALTER ROLE [MSReplPAL_5_10] ADD MEMBER [csd\Prod_BI_ReportServer_User]
GO
ALTER ROLE [MSReplPAL_5_11] ADD MEMBER [csd\Prod_BI_ReportServer_User]
GO

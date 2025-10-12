USE [CentralSupplierMaster_Prod]
GO
/****** Object:  DatabaseRole [MSReplPAL_5_1]    Script Date: 2025-10-12 12:09:39 PM ******/
CREATE ROLE [MSReplPAL_5_1]
GO
ALTER ROLE [MStran_PAL_role] ADD MEMBER [MSReplPAL_5_1]
GO

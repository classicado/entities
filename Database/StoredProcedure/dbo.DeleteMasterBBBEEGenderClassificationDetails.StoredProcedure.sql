USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[DeleteMasterBBBEEGenderClassificationDetails]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Jemaine Shezi
-- Create date: 2016-07-20
-- Description:	
-- =============================================
CREATE PROCEDURE [dbo].[DeleteMasterBBBEEGenderClassificationDetails](@MasterSupplierIdentificationID INT)
AS
     BEGIN
         DELETE FROM [dbo].[MasterBBBEEGenderClassificationDetails]
         WHERE [MasterBBBEEDetailsID] IN
         (
             SELECT MBD.MasterBBBEEDetailsID
             FROM dbo.LinkMasterSupplierBBBEEDetails LMSB
                  INNER JOIN dbo.MasterBBBEEDetails MBD ON MBD.MasterBBBEEDetailsID = LMSB.MasterBBBEEDetailsID
             WHERE LMSB.MasterSupplierIdentificationID = @MasterSupplierIdentificationID
         );
     END;

GO

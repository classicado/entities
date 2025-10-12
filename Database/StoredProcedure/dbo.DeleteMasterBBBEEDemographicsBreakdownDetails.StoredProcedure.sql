USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[DeleteMasterBBBEEDemographicsBreakdownDetails]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Jemaine Shezi
-- Create date: 2016-07-20
-- Description:	
-- =============================================
CREATE PROCEDURE [dbo].[DeleteMasterBBBEEDemographicsBreakdownDetails](@MasterSupplierIdentificationID INT)
AS
     BEGIN
         DELETE MBDB
         FROM [dbo].[MasterBBBEEDemographicsBreakdownDetails] MBDB
              INNER JOIN [dbo].[MasterBBBEEGenderClassificationDetails] MBGC ON MBGC.[MasterBBBEEGenderClassificationID] = MBDB.[MasterBBBEEGenderClassificationID]
         WHERE MBGC.[MasterBBBEEDetailsID] IN
         (
             SELECT MBD.MasterBBBEEDetailsID
             FROM dbo.LinkMasterSupplierBBBEEDetails LMSB
                  INNER JOIN dbo.MasterBBBEEDetails MBD ON MBD.MasterBBBEEDetailsID = LMSB.MasterBBBEEDetailsID
             WHERE LMSB.MasterSupplierIdentificationID = @MasterSupplierIdentificationID
         );
     END;

GO

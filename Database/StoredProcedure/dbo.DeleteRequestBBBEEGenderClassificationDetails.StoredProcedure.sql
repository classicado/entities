USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[DeleteRequestBBBEEGenderClassificationDetails]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Jemaine Shezi
-- Create date: 2016-07-20
-- Description:	
-- =============================================
CREATE PROCEDURE [dbo].[DeleteRequestBBBEEGenderClassificationDetails](@RequestSupplierIdentificationID INT)
AS
     BEGIN
         DELETE FROM [dbo].[RequestBBBEEGenderClassificationDetails]
         WHERE [RequestBBBEEDetailsID] IN
         (
             SELECT MBD.RequestBBBEEDetailsID
             FROM dbo.LinkRequestSupplierBBBEEDetails LMSB
                  INNER JOIN dbo.RequestBBBEEDetails MBD ON MBD.RequestBBBEEDetailsID = LMSB.RequestBBBEEDetailsID
             WHERE LMSB.RequestSupplierIdentificationID = @RequestSupplierIdentificationID
         );
     END;

GO

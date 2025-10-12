USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[DeleteRequestIndustryClassification]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Wickus Odendaal
-- Create date: 2016/07/07
-- Description:	Delete the specified RequestIndustryClassification
-- =============================================
CREATE PROCEDURE [dbo].[DeleteRequestIndustryClassification]
    @RequestSupplierIdentificationID INT
AS
BEGIN
    SET NOCOUNT ON;

    DELETE FROM
        [dbo].[RequestIndustryClassification]
    WHERE
        [RequestSupplierIdentificationID] = @RequestSupplierIdentificationID;
END
GO

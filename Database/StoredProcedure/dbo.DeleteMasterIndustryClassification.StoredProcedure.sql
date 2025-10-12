USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[DeleteMasterIndustryClassification]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Wickus Odendaal
-- Create date: 2016/07/07
-- Description:	Delete the specified MasterIndustryClassification
-- =============================================
CREATE PROCEDURE [dbo].[DeleteMasterIndustryClassification]
    @MasterSupplierIdentificationID INT
AS
BEGIN
    SET NOCOUNT ON;

    DELETE FROM
        [dbo].[MasterIndustryClassification]
    WHERE
        [MasterSupplierIdentificationID] = @MasterSupplierIdentificationID;
END
GO

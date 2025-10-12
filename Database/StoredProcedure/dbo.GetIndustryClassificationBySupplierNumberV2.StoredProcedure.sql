USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetIndustryClassificationBySupplierNumberV2]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		
-- Create date: 
-- Description:	
-- =============================================
CREATE PROCEDURE [dbo].[GetIndustryClassificationBySupplierNumberV2] 
	@SupplierNumber VARCHAR(20)
AS
BEGIN
	SET NOCOUNT ON;

	SELECT mdic.Code, 
	       PercentageRanking, 
		   CoreIndustryIndicator 
	  FROM MasterIndustryClassification mic 
	  JOIN MDIndustryClassification mdic 
	    ON mdic.IndustryClassificationID = mic.MDIndustryClassificationID
	  JOIN MasterSupplierIdentification msi 
	    ON msi.MasterSupplierIdentificationID =mic.MasterSupplierIdentificationID
	 WHERE msi.SupplierNumber = @SupplierNumber
END
GO

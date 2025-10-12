USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateRequestCoreIndustryIndicator]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Wickus Odendaal
-- Create date: 2016/07/18
-- Description:	Inserts or updates a Request Core Industry Indicator on Request Industry Classification
-- Usage:		EXEC [dbo].[AddUpdateRequestCoreIndustryIndicator] 1264
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateRequestCoreIndustryIndicator]
	@RequestSupplierIdentificationID INT
AS
BEGIN
    SET NOCOUNT ON;
    
	DECLARE @RequestIndustryClassificationID INT
			,@MaxPercentageRanking DECIMAL(18,2);

	SET @MaxPercentageRanking = (SELECT TOP 1
									MAX([PercentageRanking]) [MaxPercentageRanking]
								 FROM [dbo].[RequestIndustryClassification]
								 WHERE 
									[RequestSupplierIdentificationID] = @RequestSupplierIdentificationID
								);

	SET @RequestIndustryClassificationID = (SELECT TOP 1 
												[RequestIndustryClassificationID]
											FROM [dbo].[RequestIndustryClassification]
											WHERE 
												[RequestSupplierIdentificationID] = @RequestSupplierIdentificationID
												AND [PercentageRanking] = @MaxPercentageRanking
											);

    UPDATE [dbo].[RequestIndustryClassification] SET [CoreIndustryIndicator] = 0 WHERE [RequestSupplierIdentificationID] = @RequestSupplierIdentificationID;
	UPDATE [dbo].[RequestIndustryClassification] SET [CoreIndustryIndicator] = 1 WHERE [RequestIndustryClassificationID] = @RequestIndustryClassificationID;
END
GO

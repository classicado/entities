USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetRequestIndustryClassificationDetails]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Wickus Odendaal
-- Create date: 2016/07/06
-- Description:	Selects the details for the specified RequestIndustryClassification
--Usage:		EXEC [dbo].[GetRequestIndustryClassificationDetails] 1
-- =============================================
CREATE PROCEDURE [dbo].[GetRequestIndustryClassificationDetails]
    @RequestIndustryClassificationID INT
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
         A.[RequestIndustryClassificationID]
        ,A.[RequestSupplierIdentificationID]
        ,A.[MDIndustryClassificationID]
		,B.[Name] [IndustryClassification]
        ,A.[PercentageRanking]
        ,A.[CoreIndustryIndicator]
		,ISNULL(A.[SubmitDate], '1900/01/01') [SubmitDate]
    FROM
        [dbo].[RequestIndustryClassification] A WITH(NOLOCK)
		INNER JOIN [dbo].[MDIndustryClassification] B WITH(NOLOCK) ON [B].[IndustryClassificationID] = [A].[MDIndustryClassificationID]
    WHERE
        [RequestIndustryClassificationID] = @RequestIndustryClassificationID;
END
GO

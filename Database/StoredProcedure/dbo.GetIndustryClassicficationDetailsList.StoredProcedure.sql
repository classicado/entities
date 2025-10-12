USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetIndustryClassicficationDetailsList]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Wickus Odendaal
-- Create date: 2016/07/07
-- Description:	Get List of Supplier Industry Classifications for a specific supplier
-- Usage:		EXEC dbo.[GetIndustryClassicficationDetailsList] 2615, 2214
-- =============================================
CREATE PROCEDURE [dbo].[GetIndustryClassicficationDetailsList]
	 @RequestSupplierIdentificationID INT
	,@MasterSupplierIdentificationID INT
AS
BEGIN
	SET NOCOUNT ON;

	IF (@RequestSupplierIdentificationID) > 0
	SELECT 
		 A.[IndustryClassificationID]
		,A.[Name] [IndustryClassification]
		,A.[ParentIndustryClassificationID]
		,B.[PercentageRanking]
	FROM [dbo].[MDIndustryClassification] A
	LEFT JOIN [dbo].[RequestIndustryClassification] B ON B.[MDIndustryClassificationID] = A.[IndustryClassificationID]
													AND B.[RequestSupplierIdentificationID] = @RequestSupplierIdentificationID
	ORDER BY
		CASE WHEN ISNULL(A.[ParentIndustryClassificationID], 0) = 0 AND B.[PercentageRanking] = 100 THEN B.[PercentageRanking] END Desc,
		A.Name;

	IF (@MasterSupplierIdentificationId) > 0
	SELECT 
		 A.[IndustryClassificationID]
		,A.[Name] [IndustryClassification]
		,A.[ParentIndustryClassificationID]
		,B.[PercentageRanking]
	FROM [dbo].[MDIndustryClassification] A
	LEFT JOIN [dbo].[MasterIndustryClassification] B ON B.[MDIndustryClassificationID] = A.[IndustryClassificationID]
													AND B.[MasterSupplierIdentificationID] = @MasterSupplierIdentificationID
	ORDER BY
		CASE WHEN ISNULL(A.[ParentIndustryClassificationID], 0) = 0 AND B.[PercentageRanking] = 100 THEN B.[PercentageRanking] END Desc,
		A.Name;
END
GO

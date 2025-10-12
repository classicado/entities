USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetIndustryClassicficationOverviewList]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Wickus Odendaal
-- Create date: 2016/07/15
-- Description:	Get List of Supplier Industry Classifications for a specific supplier
-- Usage:		EXEC dbo.[GetIndustryClassicficationOverviewList] 0, 53
-- =============================================
CREATE PROCEDURE [dbo].[GetIndustryClassicficationOverviewList]
	 @RequestSupplierIdentificationID INT
	,@MasterSupplierIdentificationID INT
AS
BEGIN
	SET NOCOUNT ON;

	DECLARE @IndustryClassicficationOverviewTable AS TABLE 
		([IndustryClassificationID] INT NOT NULL
		,[PercentageRanking] DECIMAL(18,2) NOT NULL
		,[CoreIndustryIndicator] BIT NOT NULL
		,[RequestDetailID] INT NOT NULL);

	IF (@RequestSupplierIdentificationID) > 0
	BEGIN
		INSERT INTO @IndustryClassicficationOverviewTable
		SELECT 
			 A.[RequestIndustryClassificationID] [IndustryClassificationID]
			,A.[PercentageRanking]
			,A.[CoreIndustryIndicator]
			,A.[RequestDetailID]
		FROM [dbo].[RequestIndustryClassification] A WITH(NOLOCK)
		INNER JOIN [dbo].[LinkRequestSupplier] B WITH(NOLOCK) ON B.[RequestSupplierIdentificationID] = A.[RequestSupplierIdentificationID]
		INNER JOIN [dbo].[Request] C WITH(NOLOCK) ON C.[RequestID] = B.[RequestID]
										AND C.[RequestStateID] <> 5
		INNER JOIN [dbo].[RequestDetail] D WITH(NOLOCK) ON D.[RequestID] = C.[RequestID]
		INNER JOIN [dbo].[MDRequestAction] E WITH (NOLOCK) ON E.[RequestActionID] = D.[RequestDetailActionID]
																	AND E.[Name] IN ('AddSupplierIndustryClassification', 'EditSupplierIndustryClassification')
		INNER JOIN [dbo].[MDIndustryClassification] F ON F.[IndustryClassificationID] = A.[MDIndustryClassificationID]
														AND F.[ParentIndustryClassificationID] IS NOT NULL
		WHERE
			A.[RequestSupplierIdentificationID] = @RequestSupplierIdentificationID;	
	END	

	IF (SELECT COUNT(1) FROM @IndustryClassicficationOverviewTable) < 1
	BEGIN
		INSERT INTO @IndustryClassicficationOverviewTable
		SELECT 
		    A.[MasterIndustryClassificationID] [IndustryClassificationID]
		   ,A.[PercentageRanking]
		   ,A.[CoreIndustryIndicator]
		   ,0 [RequestDetailID]
		FROM [dbo].[MasterIndustryClassification] A WITH(NOLOCK)
		INNER JOIN [dbo].[MDIndustryClassification] B ON B.[IndustryClassificationID] = A.[MDIndustryClassificationID]
														AND B.[ParentIndustryClassificationID] IS NOT NULL
		WHERE
			[MasterSupplierIdentificationID] = @MasterSupplierIdentificationID;
	END
	
	SELECT 
	    [IndustryClassificationID]
	   ,[PercentageRanking]
	   ,[CoreIndustryIndicator]
	   ,[RequestDetailID]
	FROM @IndustryClassicficationOverviewTable;
END
GO

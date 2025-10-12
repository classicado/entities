USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetIndustryClassicficationList]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Wickus Odendaal
-- Create date: 2016/07/07
-- Description:	Get List of Supplier Industry Classifications for a specific supplier
-- Usage:		EXEC dbo.[GetIndustryClassicficationList] 80, 0
-- =============================================
CREATE PROCEDURE [dbo].[GetIndustryClassicficationList]
	 @RequestSupplierIdentificationID INT
	,@MasterSupplierIdentificationID INT
AS
BEGIN
	SET NOCOUNT ON;

	DECLARE @IndustryClassicficationListTable AS TABLE (
		 [MainGroup] VARCHAR (200) NOT NULL
		,[DivisionsSelected] INT NOT NULL
		,[Status] VARCHAR(50) NOT NULL)

	IF (@RequestSupplierIdentificationID) <> 0
		BEGIN
			INSERT INTO @IndustryClassicficationListTable
			SELECT 
				 C.[Name] [MainGroup]
				,COUNT(C.[IndustryClassificationID]) [DivisionsSelected]
				,I.[Name] [Status]
			FROM [dbo].[RequestIndustryClassification] A WITH (NOLOCK)
			INNER JOIN [dbo].[MDIndustryClassification] B WITH (NOLOCK) ON B.[IndustryClassificationID] = A.[MDIndustryClassificationID]
			INNER JOIN [dbo].[MDIndustryClassification] C WITH (NOLOCK) ON C.[IndustryClassificationID] = B.[ParentIndustryClassificationID]
			INNER JOIN [dbo].[LinkRequestSupplier] E WITH (NOLOCK) ON E.[RequestSupplierIdentificationID] = A.[RequestSupplierIdentificationID]
			INNER JOIN [dbo].[Request] F WITH (NOLOCK) ON F.[RequestID] = E.[RequestID]
															AND F.[RequestStateID] <> 5
			INNER JOIN [dbo].[RequestDetail] G WITH (NOLOCK) ON G.[RequestID] = E.[RequestID]
			INNER JOIN [dbo].[MDRequestAction] H WITH (NOLOCK) ON H.[RequestActionID] = G.[RequestDetailActionID]
																AND H.[Name] IN (
																'AddSupplierIndustryClassification',
																'EditSupplierIndustryClassification')
			INNER JOIN [dbo].[MDRequestState] I WITH (NOLOCK) ON I.[RequestStateID] = G.[RequestStateID]
			WHERE 
				A.[RequestSupplierIdentificationID] = @RequestSupplierIdentificationId
			GROUP BY
				 C.[Name]
				,I.[Name];
		END

	--No request data found check master
	IF (SELECT COUNT(1) FROM @IndustryClassicficationListTable) = 0
		BEGIN
			SELECT 
				 C.[Name] [MainGroup]
				,COUNT(C.[IndustryClassificationID]) [DivisionsSelected]
				,'Active' [Status]
			FROM [dbo].[MasterIndustryClassification] A WITH (NOLOCK)
			INNER JOIN [dbo].[MDIndustryClassification] B WITH (NOLOCK) ON B.[IndustryClassificationID] = A.[MDIndustryClassificationID]
			INNER JOIN [dbo].[MDIndustryClassification] C WITH (NOLOCK) ON C.[IndustryClassificationID] = B.[ParentIndustryClassificationID]
			WHERE 
				A.[MasterSupplierIdentificationID] = @MasterSupplierIdentificationID
			GROUP BY
				 C.[Name]
				
		END

		SELECT 
		    [MainGroup]
		   ,[DivisionsSelected]
		   ,[Status] 
		FROM @IndustryClassicficationListTable
		ORDER BY
			[MainGroup];
END
GO

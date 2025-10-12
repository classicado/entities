USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDSupplierClassificationListSearch]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects a list of all MDSupplierClassification for the search criteria
-- Usage:		EXEC [dbo].[GetMDSupplierClassificationListSearch] '', 13
-- =============================================
CREATE PROCEDURE [dbo].[GetMDSupplierClassificationListSearch]
	 @SearchValue VARCHAR(500)
	,@RoleID INT
AS
BEGIN
	SET NOCOUNT ON;

	SET @SearchValue = ISNULL(@SearchValue, '');
	
	if(@RoleID = 0)
	BEGIN
		SELECT DISTINCT
	 		 A.[SupplierClassificationID]
			,A.[Name]
		FROM
			[dbo].[MDSupplierClassification] A WITH(NOLOCK)
		WHERE
			(A.[Name] Like '%' + @SearchValue + '%')
			AND A.[IsActive] = 1 
			AND A.[EffectiveDate] < GETDATE()
		ORDER BY
			A.[Name];	
	END ELSE
	BEGIN
		SELECT DISTINCT
	 		 A.[SupplierClassificationID]
			,A.[Name]
		FROM
			[dbo].[MDSupplierClassification] A WITH(NOLOCK)
			INNER JOIN [dbo].[LinkIndicator] B WITH(NOLOCK) ON B.[SupplierClassificationID] = A.[SupplierClassificationID]
			INNER JOIN [dbo].[LinkRole] C WITH(NOLOCK) ON C.[LinkIndicatorID] = B.[LinkIndicatorID]
														  AND C.[RoleID] = @RoleID
		WHERE
			(A.[Name] Like '%' + @SearchValue + '%')
			AND A.[IsActive] = 1 
			AND A.[EffectiveDate] < GETDATE()
		ORDER BY
			A.[Name];	
	END
END
GO

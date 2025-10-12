USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDSupplierSubClassificationClassificationID]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Wickus Odendaal
-- Create date: 2015-05-13
-- Description:	Selects a list of all MDSupplierSubClassification for a spesific Supplier Classification
-- Usage:		EXEC [dbo].[GetMDSupplierSubClassificationClassificationID] 4, 12
-- =============================================
CREATE PROCEDURE [dbo].[GetMDSupplierSubClassificationClassificationID]
	 @SupplierClassificationID INT
	,@RoleID INT
AS
BEGIN
	SET NOCOUNT ON;

	SELECT DISTINCT
				B.[SupplierSubClassificationID]
			   ,B.[Name]
			   ,B.[Code]
			FROM [dbo].[LinkIndicator] A WITH(NOLOCK)
			INNER JOIN [dbo].[LinkRole] C WITH(NOLOCK) ON C.[LinkIndicatorID] = A.[LinkIndicatorID]
														  AND C.[RoleID] = @RoleID
			INNER JOIN [dbo].[MDSupplierSubClassification] B WITH(NOLOCK) ON B.[SupplierSubClassificationID] = A.[SupplierSubClassificationID]
																			AND B.[IsActive] = 1
																			AND B.[EffectiveDate] < GETDATE()
			
			WHERE 
				A.[SupplierClassificationID] = @SupplierClassificationID
			ORDER BY
				[Name];	
END
GO

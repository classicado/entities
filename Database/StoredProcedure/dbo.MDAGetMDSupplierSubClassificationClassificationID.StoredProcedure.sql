USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[MDAGetMDSupplierSubClassificationClassificationID]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Kgaugelo Ledwaba
-- Create date: 2016-05-09
-- Description:	Selects a list of all MDSupplierSubClassification for a spesific Supplier Classification
-- =============================================
CREATE PROCEDURE [dbo].[MDAGetMDSupplierSubClassificationClassificationID]
	 @SupplierClassificationID INT
AS
BEGIN
	SET NOCOUNT ON;

	SELECT DISTINCT
		 B.[SupplierSubClassificationID]
		,B.[Name]
		,B.[Code]
	FROM [dbo].[LinkIndicator] A WITH(NOLOCK)
	INNER JOIN [dbo].[MDSupplierSubClassification] B WITH(NOLOCK) ON B.[SupplierSubClassificationID] = A.[SupplierSubClassificationID]
																	AND B.[IsActive] = 1
																	AND B.[EffectiveDate] <= GETDATE()
	WHERE 
		A.[SupplierClassificationID] = @SupplierClassificationID
	ORDER BY
		B.[Name];	
	END
GO

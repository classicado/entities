USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[MDAGetMDGovernmentTypeListSupplierSubClassificationID]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Kgaugelo Ledwaba
-- Create date: 2016-05-09
-- Description:	Get MDGovernmentTypes based on SupplierSubClassificationID
-- Usage:		EXEC [dbo].[MDAGetMDGovernmentTypeListSupplierSubClassificationID] 1
-- =============================================
CREATE PROCEDURE [dbo].[MDAGetMDGovernmentTypeListSupplierSubClassificationID]
	 @SupplierSubClassificationID INT
AS
BEGIN
	SET NOCOUNT ON;

	SELECT 
		B.[GovernmentTypeID]
	   ,B.[Name]
	   ,B.[Code]
	   ,B.[IsActive]
	   ,ISNULL(B.[OoSIDNumber], '') AS [OoSIDNumber]
	FROM [dbo].[LinkIndicator] A  WITH (NOLOCK)
	INNER JOIN [dbo].[MDGovernmentType] B  WITH (NOLOCK) 
	ON B.[GovernmentTypeID] = A.[GovernmentTypeID]
							AND B.[EffectiveDate] <= GETDATE()
	WHERE 
		A.[SupplierSubClassificationID] = @SupplierSubClassificationID
	ORDER BY 
		B.[Name];
END
GO

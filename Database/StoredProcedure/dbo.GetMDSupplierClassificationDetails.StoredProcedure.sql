USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDSupplierClassificationDetails]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects the details for the specified MDSupplierClassification
-- =============================================
CREATE PROCEDURE [dbo].[GetMDSupplierClassificationDetails]
	@SupplierClassificationID INT
AS
BEGIN
	SET NOCOUNT ON;

	SELECT
		     [SupplierClassificationID]
		    ,[Name]
		    ,[Code]
			,[IsActive]
		    ,[EffectiveDate]
	FROM [dbo].[MDSupplierClassification] WITH(NOLOCK)
	WHERE
		[SupplierClassificationID] = @SupplierClassificationID
	ORDER BY 
		[Name];
END
GO

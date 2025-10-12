USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDSupplierSubClassificationDetails]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects the details for the specified MDSupplierSubClassification
-- =============================================
CREATE PROCEDURE [dbo].[GetMDSupplierSubClassificationDetails]
	@SupplierSubClassificationID INT
AS
BEGIN
	SET NOCOUNT ON;

	SELECT 
		[SupplierSubClassificationID]
        ,[Name]
        ,[Code]
        ,[IsActive]
        ,[EventCode]
		,[EffectiveDate]
	FROM [dbo].[MDSupplierSubClassification] WITH(NOLOCK)
	WHERE
		[SupplierSubClassificationID] = @SupplierSubClassificationID
		AND [IsActive] = 1
		AND [EffectiveDate] < GETDATE()
	ORDER BY
		[Name];
END

GO

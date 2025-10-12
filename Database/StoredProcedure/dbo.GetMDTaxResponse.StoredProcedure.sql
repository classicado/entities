USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDTaxResponse]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects a list of all MDAssociationStatus for the search criteria
-- =============================================
CREATE PROCEDURE [dbo].[GetMDTaxResponse]
    @SARSMessage VARCHAR(90)
AS
BEGIN
    SET NOCOUNT ON;


    SELECT 
         [TaxResponsesID]
        ,[Name]
		,[OverallStatus]
    FROM
        [dbo].[MDTaxResponse] WITH(NOLOCK)
    WHERE
        (LOWER([Name]) LIKE LOWER(@SARSMessage) + '%') 
		AND [IsActive] = 1 
    ORDER BY
        [Name];
END


GO

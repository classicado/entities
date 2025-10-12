USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDSystemNewsCategoriesDetails]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects the details for the specified MDSystemNewsCategories
-- =============================================
CREATE PROCEDURE [dbo].[GetMDSystemNewsCategoriesDetails]
(
    @SystemNewsCategoryID int
    
)
AS
BEGIN
	SET NOCOUNT ON;
	SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;

	SELECT
        [SystemNewsCategoryID],
        [Name],
        [Code],
        [IsActive],
        [EffectiveDate],
        [IconUrl],
        [IconColorCode],
        [ShowFromAndToDate],
        [PopulateSystemNotifications]
        
	FROM
        [MDSystemNewsCategories]
	WHERE
		SystemNewsCategoryID = @SystemNewsCategoryID
        
END
GO

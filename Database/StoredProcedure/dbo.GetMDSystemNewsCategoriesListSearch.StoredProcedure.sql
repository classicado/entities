USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDSystemNewsCategoriesListSearch]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects a list of all MDSystemNewsCategories for the search criteria
-- =============================================
CREATE PROCEDURE [dbo].[GetMDSystemNewsCategoriesListSearch]
(
	@SearchValue Varchar(500)
)
AS
BEGIN
	SET NOCOUNT ON;

	SET @SearchValue = ISNULL(@SearchValue, '')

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
		(
			[Name] Like '%' + @SearchValue + '%'
		)
		AND [IsActive] = 1
	ORDER BY
		[Name]
END
GO

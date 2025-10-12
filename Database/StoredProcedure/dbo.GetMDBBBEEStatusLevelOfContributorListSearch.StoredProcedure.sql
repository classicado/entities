USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDBBBEEStatusLevelOfContributorListSearch]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Christo Steyn
-- Create date:
-- Description:	Selects a list of all MDBBBEEStatusLevelOfContributor for the search criteria
-- =============================================
CREATE PROCEDURE [dbo].[GetMDBBBEEStatusLevelOfContributorListSearch]
(
	@SearchValue Varchar(500)
)
AS
BEGIN
	SET NOCOUNT ON;

	SET @SearchValue = ISNULL(@SearchValue, '')

	SELECT
        [BBBEEStatusLevelOfContributorID],
        [Name],
        [Code],
        [IsActive],
        [EffectiveDate]        
	FROM
        [MDBBBEEStatusLevelOfContributor]
	WHERE
		(
			[Name] Like '%' + @SearchValue + '%'
		)
		AND IsActive = 1
	ORDER BY
		[Name]
END
GO

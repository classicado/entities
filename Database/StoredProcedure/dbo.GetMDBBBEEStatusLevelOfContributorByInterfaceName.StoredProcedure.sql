USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDBBBEEStatusLevelOfContributorByInterfaceName]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Christo Steyn
-- Create date:
-- Description:	Selects a list of all MDBBBEEStatusLevelOfContributor for the search criteria
-- =============================================
CREATE PROCEDURE [dbo].[GetMDBBBEEStatusLevelOfContributorByInterfaceName]
(
	@InterfaceValue Varchar(500)
)
AS
BEGIN
	SET NOCOUNT ON;
	SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED

	SELECT
        [BBBEEStatusLevelOfContributorID],
        [Name],
        [Code],
        [IsActive],
        [EffectiveDate]        
	FROM
        [MDBBBEEStatusLevelOfContributor] 
	WHERE
		UPPER(InterfaceValue) = UPPER(LTRIM(RTRIM(@InterfaceValue)))
END
GO

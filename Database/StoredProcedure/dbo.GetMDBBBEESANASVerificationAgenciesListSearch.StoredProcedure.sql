USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDBBBEESANASVerificationAgenciesListSearch]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Christo Steyn
-- Create date:
-- Description:	Selects a list of all MDBBBEESANASVerificationAgencies for the search criteria
-- =============================================
CREATE PROCEDURE [dbo].[GetMDBBBEESANASVerificationAgenciesListSearch]
(
	@SearchValue Varchar(500)
)
AS
BEGIN
	SET NOCOUNT ON;

	SET @SearchValue = ISNULL(@SearchValue, '')

	SELECT
        [SanasVerificationAgencyID],
        [Name],
        [Code],
        [Status],
        [IsActive],
        [EffectiveDate]        
	FROM
        [MDBBBEESANASVerificationAgencies]
	WHERE
		(
			[Name] Like '%' + @SearchValue + '%'
		)
		AND IsActive = 1
END
GO

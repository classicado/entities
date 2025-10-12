USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDSANASBBBEEVerificationAgenciesListSearch]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Nhlamulo Shingange
-- Create date:
-- Description:	Selects a list of all MDSANASBBBEEVerificationAgencies for the search criteria
-- =============================================
CREATE PROCEDURE [dbo].[GetMDSANASBBBEEVerificationAgenciesListSearch]
(
	@SearchValue Varchar(500)
)
AS
BEGIN
	SET NOCOUNT ON;

	SET @SearchValue = ISNULL(@SearchValue, '')

	SELECT
        [SANASBBBEEVerificationAgencyID],
        [Name],
        [Code],
        [VerificationRegulator],
        [IsActive],
        [EffectiveDate]        
	FROM
        [MDSANASBBBEEVerificationAgency]
	WHERE
		(
			[Name] Like '%' + @SearchValue + '%' or [Code] Like '%' + @SearchValue + '%'
		)
END

GO

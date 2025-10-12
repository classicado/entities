USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDSANASBBBEEVerificationAgencyListSearch]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects a list of all MDSANASBBBEEVerificationAgency for the search criteria
-- =============================================
CREATE PROCEDURE [dbo].[GetMDSANASBBBEEVerificationAgencyListSearch]
	@SearchValue VARCHAR(500)
AS
BEGIN
	SET NOCOUNT ON;

	SET @SearchValue = ISNULL(@SearchValue, '');

	SELECT
            [SANASBBBEEVerificationAgencyID]
           ,[Name]
	FROM
        [dbo].[MDSANASBBBEEVerificationAgency] WITH(NOLOCK)
	WHERE
		([PracticeNumber] LIKE '%' + @SearchValue + '%'
			OR
			[Name] LIKE '%' + @SearchValue + '%'
			OR
			[VerificationRegulator] LIKE '%' + @SearchValue + '%'
		)
	ORDER BY
		[Name];
END

GO

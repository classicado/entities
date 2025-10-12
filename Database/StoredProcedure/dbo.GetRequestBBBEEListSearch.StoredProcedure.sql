USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetRequestBBBEEListSearch]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects a list of all RequestBBBEE for the search criteria
-- =============================================
CREATE PROCEDURE [dbo].[GetRequestBBBEEListSearch]
(
	@SearchValue Varchar(500)
)
AS
BEGIN
	SET NOCOUNT ON;

	SET @SearchValue = ISNULL(@SearchValue, '')

	SELECT
        RequestBBBEEID,
		IsNotAvailable,
        IsNonCompliantContributorAcknowledgement,
        IsAreExemptedMicroEnterprise,
        EMESectorCharter,
        RevenueEqualLessEMEThreshold,
        BBBEEVerificationRegulatorID,
        SANASBBBEEVerificationAgencyID,
        BBBEEStatusLevelOfContributorID,
        CreatedUserID,
        CreatedDate,
        EditUserID,
        EditDate
        
	FROM
        RequestBBBEE WITH(NOLOCK)
END

GO

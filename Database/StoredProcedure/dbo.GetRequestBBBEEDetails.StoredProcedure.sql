USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetRequestBBBEEDetails]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects the details for the specified RequestBBBEE
-- =============================================
CREATE PROCEDURE [dbo].[GetRequestBBBEEDetails]
(
	@RequestBBBEEID int
)
AS
BEGIN
	SET NOCOUNT ON;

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
	WHERE
		RequestBBBEEID = @RequestBBBEEID
END

GO

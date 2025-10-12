USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDBBBEESANASVerificationRegulatorsList]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Nhlamulo Shingange
-- Create date:
-- Description:	Selects a list of all MDBBBEESANASVerificationAgencies for the search criteria
-- =============================================
CREATE PROCEDURE [dbo].[GetMDBBBEESANASVerificationRegulatorsList]
AS
BEGIN
	SET NOCOUNT ON;

	SELECT DISTINCT [VerificationRegulator],(select Sum(SANASBBBEEVerificationAgencyID) ) as 'SANASBBBEEVerificationAgencyID'
	FROM
        [MDSANASBBBEEVerificationAgency]

		GROUP BY [VerificationRegulator]
END

GO

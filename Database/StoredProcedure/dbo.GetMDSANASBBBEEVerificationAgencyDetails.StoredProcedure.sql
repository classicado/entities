USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDSANASBBBEEVerificationAgencyDetails]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects the details for the specified MDSANASBBBEEVerificationAgency
-- =============================================
CREATE PROCEDURE [dbo].[GetMDSANASBBBEEVerificationAgencyDetails]
	@SANASBBBEEVerificationAgencyID int
AS
BEGIN
	SET NOCOUNT ON;

	SELECT
        [SANASBBBEEVerificationAgencyID]
       ,[Name]
       ,[Code]
       ,[VerificationRegulator]
       ,[PracticeNumber]
       ,[IsActive]
	FROM
        [dbo].[MDSANASBBBEEVerificationAgency] WITH(NOLOCK)
	WHERE
		[SANASBBBEEVerificationAgencyID] = @SANASBBBEEVerificationAgencyID
	ORDER BY [Name];
END

GO

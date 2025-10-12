USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetRequestOwnershipDetails]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects the details for the specified RequestOwnership
-- =============================================
CREATE PROCEDURE [dbo].[GetRequestOwnershipDetails]
(
	@RequestOwnershipID Int
)
AS
BEGIN
	SET NOCOUNT ON;

	SELECT
        RequestOwnershipID,
        IDTypeID,
        IDNumber,
        SAIDNumber,
        ForeignPassportNumber,
		WorkPermitNumber,
		ForeignIDNUmber,
        CountryID,
        Name,
        Surname,
        DirectorTypeID,
        DirectorStatusID,
        AppointmentDate,
		IsActive,
        CeatedUserID,
        CreatedDate,
        EditUserID,
        EditDate,
		ISNULL(MasterOwnershipID,0) MasterOwnershipID,
        ISNULL([SubmitDate], '1900/01/01') [SubmitDate],
		SACompanyRegistrationNumber,
		SATrustNumber,
		NonProfitOrganisationNumber,
		CIPCOriginalNumber
	FROM
        RequestOwnership WITH(NOLOCK)
	WHERE
		RequestOwnershipID = @RequestOwnershipID
END
GO

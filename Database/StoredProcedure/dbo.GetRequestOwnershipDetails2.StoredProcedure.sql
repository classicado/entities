USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetRequestOwnershipDetails2]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
Create     PROCEDURE [dbo].[GetRequestOwnershipDetails2]
    @RequestOwnershipID INT
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
        A.[RequestOwnershipID]
        ,A.[IDTypeID]
        ,A.[IDNumber]
        ,A.[SAIDNumber]
        ,A.[ForeignPassportNumber]
        ,A.[WorkPermitNumber]
        ,A.[ForeignIDNUmber]
        ,A.[CountryID]
        ,A.[Name]
        ,A.[Surname]
        ,A.[DirectorStatusID]
        ,A.[AppointmentDate]
        ,A.[IsActive]
        ,A.[CeatedUserID]
        ,A.[CreatedDate]
        ,A.[EditUserID]
        ,A.[EditDate]
        ,ISNULL(a.[MasterOwnershipID], 0) [MasterOwnershipID]
        ,E.[Name] [RequestStatus]
        ,D.[RequestDetailID]
        ,F.[RequestSupplierIdentificationID]
		,A.[LastValidationDate]
		,(SELECT STUFF((SELECT 
				',' + Y.[Name]
				FROM [dbo].[RequestOwnershipDirectorType] Z WITH (NOLOCK)
				INNER JOIN [dbo].[MDDirectorType] Y WITH (NOLOCK) ON Y.[DirectorTypeID] = Z.[DirectorTypeID]
				WHERE Z.[RequestOwnershipID] = A.[RequestOwnershipID]
				GROUP BY Y.[Name]
				ORDER BY Y.[Name]
				FOR XML PATH('')), 1, 1, '')) [DirectorType]
		,ISNULL((SELECT DISTINCT FT_TBL.[SuburbName] + ', ' + FT_TBL.[CityName]  FROM vFTSMDLocalityXML AS FT_TBL WHERE [FT_TBL].[SuburbID] = A.SuburbID), '') AS SuburbName
		,'' as DirectorType
		,'' as SuburbName
		,ISNULL(A.SuburbID, 0) AS SuburbID
		,ISNULL(A.IsSIImport, 0) AS IsSIImport
		,ISNULL(A.IsOwner, 0) AS IsOwner
		,ISNULL(A.CellphoneNumber, '') AS CellphoneNumber
		,ISNULL(A.Email, '') AS Email
		,ISNULL(A.GenderID, 0) AS GenderID
		,ISNULL(A.EthnicGroupID, 0) AS EthnicGroupID
		,ISNULL(A.OwnershipPercentage, 0.00) AS OwnershipPercentage
		,ISNULL(A.[SubmitDate], '1900/01/01') [SubmitDate]
		,A.SACompanyRegistrationNumber
		,A.SATrustNumber
		,A.NonProfitOrganisationNumber
		,CIPCOriginalNumber

		,A.OwnershipSource
		,ISNULL(A.[OwnershipLastValidationDate], '1900/01/01') [OwnershipLastValidationDate],
		A.ForceNumber
		,A.IDMilitaryNumber
		,A.DoctorsName
		,A.DoctorsSurname
		,A.PracticeNumber
		,ISNULL(A.[DateIssued],'1900/01/01') [DateIssued]
		,ISNULL(A.[DRDateIssued],'1900/01/01') [DRDateIssued]
    FROM
        [dbo].[RequestOwnership] A WITH (NOLOCK)
    INNER JOIN [dbo].[LinkRequestOwnership] C WITH (NOLOCK) ON C.[RequestOwnershipID] = A.[RequestOwnershipID]
    INNER JOIN [dbo].[LinkRequestSupplierOwnership] F WITH (NOLOCK) ON F.[RequestOwnershipID] = A.[RequestOwnershipID]
	INNER JOIN [dbo].[RequestDetail] D WITH (NOLOCK) ON D.[RequestDetailID] = C.[RequestDetailID]
    INNER JOIN [dbo].[MDRequestState] E WITH (NOLOCK) ON E.[RequestStateID] = D.[RequestStateID]
    WHERE
        A.[RequestOwnershipID] = @RequestOwnershipID;
END
GO

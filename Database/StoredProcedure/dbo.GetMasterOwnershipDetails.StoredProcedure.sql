USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMasterOwnershipDetails]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Nico Hougaard
-- Create date: 14 July 2015
-- Description:	Selects the details for the specified MasterOwnership
-- =============================================
CREATE   PROCEDURE [dbo].[GetMasterOwnershipDetails]
	@MasterOwnershipID INT
AS
    BEGIN
        SET NOCOUNT ON;
		SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;

        SELECT
            A.[MasterOwnershipID]
           ,A.[CountryID]
           ,A.[IDTypeID]
           ,A.[DirectorStatusID]
           ,A.[IDNumber]
           ,A.[SAIDNumber]
           ,A.[ForeignIDNUmber]
           ,A.[ForeignPassportNumber]
           ,A.[WorkPermitNumber]
           ,A.[Name]
           ,A.[Surname]
           ,A.[AppointmentDate]
           ,A.[IsActive]
           ,A.[CeatedUserID]
           ,A.[CreatedDate]
           ,A.[EditUserID]
           ,A.[EditDate]
           ,CASE WHEN [A].[IsActive] = 1 
				THEN 'Is Active'
                ELSE 'In Active'
            END [RequestStatus]
           ,C.[MasterSupplierID]
		   ,A.[LastValidationDate]
		   ,(SELECT STUFF((SELECT 
					',' + Y.[Name]
				 FROM [dbo].[MasterOwnershipDirectorType] Z
				 INNER JOIN [dbo].[MDDirectorType] Y ON Y.[DirectorTypeID] = Z.[DirectorTypeID]
				 WHERE Z.[MasterOwnershipID] = A.[MasterOwnershipID]
				 GROUP BY Y.[Name]
				 ORDER BY Y.[Name]
			FOR XML PATH('')), 1, 1, '')) [DirectorType]
			,ISNULL((SELECT DISTINCT FT_TBL.[SuburbName] + ', ' + FT_TBL.[CityName]  FROM vFTSMDLocalityXML AS FT_TBL WHERE [FT_TBL].[SuburbID] = A.SuburbID), '') AS SuburbName
			,ISNULL(A.SuburbID, 0) AS SuburbID
			,ISNULL(A.IsSIImport, 0) AS IsSIImport
			,ISNULL(A.IsOwner, 0) AS IsOwner
			,ISNULL(A.CellphoneNumber, '') AS CellphoneNumber
			,ISNULL(A.Email, '') AS Email
			,ISNULL(A.GenderID, 0) AS GenderID
			,ISNULL(A.EthnicGroupID, 0) AS EthnicGroupID
			,ISNULL(A.OwnershipPercentage, 0.00) AS OwnershipPercentage
			,A.SACompanyRegistrationNumber
			,A.SATrustNumber
			,A.NonProfitOrganisationNumber
			,A.CIPCOriginalNumber
				,A.ForceNumber
		,A.IDMilitaryNumber
		,A.DoctorsName
		,A.DoctorsSurname
		,A.PracticeNumber
		,ISNULL(A.[DateIssued],'1900/01/01') [DateIssued]
		,ISNULL(A.[DRDateIssued],'1900/01/01') [DRDateIssued]
        FROM
            [MasterOwnership] A WITH (NOLOCK)
        INNER JOIN [dbo].[LinkMasterSupplierOwnership] C WITH (NOLOCK) ON C.[MasterOwnershipID] = A.[MasterOwnershipID]
        WHERE
            A.[MasterOwnershipID] = @MasterOwnershipID;
    END
GO

USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[LOGISGetSupplierDirectors]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

/* *****************************************************************************************************
	ABSTRACT:	Returns supplier directors information for use on the LOGIS system
	AUTHOR:		JF van der Wateren

	DATE:		06/04/2016
		

	HISTORY:
	
	Date		Name & Surname		Version		Change Details
	---------	---------------		--------	--------------------------------------
	06/04/2016	JF van der Wateren	1.0.0.0		Created
	25/04/2016	JF van der Wateren	2.0.0.0		Fixed Cross Apply section where incorrect director 
												flag results where returned.
		
	******************************************************************************************************** */
CREATE PROCEDURE [dbo].[LOGISGetSupplierDirectors] 
@SupplierNumber VARCHAR(11)
AS
	SET NOCOUNT ON;
	SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;
	SELECT		DISTINCT
				ISNULL([MasterOwnership].Name,'') [DirectorName],
				ISNULL([MasterOwnership].Surname,'') [DirectorSurname],
				ISNULL([MDDirectorType].Name,'') [DirectorType],
				ISNULL([MDDirectorStatus].Name,'') [DirectorStatus],
				ISNULL([MasterOwnership].AppointmentDate,'') [AppointmentDate],
				ISNULL([MDCountry].Name,'') [Country],
				ISNULL([MDIDType].Name,'') [IdentificationType],
				CASE [MDIDType].Code 
				WHEN '001' THEN ISNULL(REPLICATE('*', DATALENGTH([MasterOwnership].SAIDNumber) - 4) + RIGHT([MasterOwnership].SAIDNumber, 4),'')
				WHEN '002' THEN ISNULL(REPLICATE('*', DATALENGTH([MasterOwnership].ForeignIDNUmber) - 4) + RIGHT([MasterOwnership].ForeignIDNUmber, 4),'')
				WHEN '003' THEN ISNULL(REPLICATE('*', DATALENGTH([MasterOwnership].ForeignPassportNumber) - 4) + RIGHT([MasterOwnership].ForeignPassportNumber, 4),'')
				WHEN '009' THEN ISNULL(REPLICATE('*', DATALENGTH([MasterOwnership].WorkPermitNumber) - 4) + RIGHT([MasterOwnership].WorkPermitNumber, 4),'')
				ELSE '' END [IdentificationNumber],
				ISNULL([DirectorFlags].[Flag],'') [AdditionalInformation]
	FROM        [MasterSupplierIdentification] WITH (NOLOCK)
	INNER JOIN  [LinkMasterSupplierOwnership] WITH (NOLOCK) ON [LinkMasterSupplierOwnership].MasterSupplierID = [MasterSupplierIdentification].MasterSupplierIdentificationID
	INNER JOIN  [MasterOwnership] WITH (NOLOCK) ON [LinkMasterSupplierOwnership].MasterOwnershipID = [MasterOwnership].MasterOwnershipID           
	INNER JOIN  [MDDirectorStatus] WITH (NOLOCK) ON [MDDirectorStatus].DirectorStatusID = [MasterOwnership].DirectorStatusID 
	INNER JOIN  [MDCountry] WITH (NOLOCK) ON [MDCountry].CountryID = [MasterOwnership].CountryID
	INNER JOIN  [MDIDType] WITH (NOLOCK) ON [MDIDType].IDTypeID = [MasterOwnership].IDTypeID       
	INNER JOIN [dbo].[MasterOwnershipDirectorType] WITH (NOLOCK) ON [MasterOwnershipDirectorType].[MasterOwnershipId] = [MasterOwnership].[MasterOwnershipId]
	INNER JOIN [dbo].[MDDirectorType] WITH (NOLOCK) ON [MasterOwnershipDirectorType].[DirectorTypeID] = [MDDirectorType].[DirectorTypeID]
	CROSS APPLY (
								SELECT 
										STUFF((SELECT '|' + [MDSupplierFlag].[Description]
										FROM        [MasterOwnership] [DirectorOwner] WITH (NOLOCK)
										INNER JOIN  [dbo].[LinkMasterSupplierSupplierFlag] WITH (NOLOCK) ON [LinkMasterSupplierSupplierFlag].MasterSupplierIdentificationID = [MasterSupplierIdentification].[MasterSupplierIdentificationID]
										INNER JOIN  [MasterSupplierFlag] WITH(NOLOCK) 
										ON			[MasterSupplierFlag].[MasterSupplierFlagID] = [LinkMasterSupplierSupplierFlag].[MasterSupplierFlagID]
										AND         [MasterSupplierFlag].[MasterSubsetID] = [DirectorOwner].[MasterOwnershipID]
										AND			[MasterSupplierFlag].Value = 1
										INNER JOIN  [MDSupplierFlag] WITH (NOLOCK) ON [MDSupplierFlag].[SupplierFlagID] = [MasterSupplierFlag].[SupplierFlagTypeID]                                        
										INNER JOIN  [MDSubset] WITH(NOLOCK) ON [MDSubset].[SubsetID] = [MasterSupplierFlag].[SubsetID]
										AND         [MDSubset].Name = 'Members/Directors'
										WHERE       [DirectorOwner].[MasterOwnershipID] = [MasterOwnership].[MasterOwnershipID]      
										ORDER BY    [MDSupplierFlag].[Description] ASC
										FOR XML PATH(''),TYPE).value('.[1]','varchar(max)'),1,1,'')
						)  [DirectorFlags] ( Flag ) 
	WHERE		[MasterSupplierIdentification].SupplierNumber = @SupplierNumber
GO

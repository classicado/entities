USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetSupplierOwnershipListRM]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Nico Hougaard
-- Create date: 2015 / 06 / 26
-- Description:	Selects a list of all RequestOwnership per supplier
-- Usage:		EXEC [dbo].[GetSupplierOwnershipListRM] 0, 5975
-- [dbo].[GetSupplierOwnershipListRM] 0, 6017



---[dbo].[GetSupplierOwnershipListRM] 0, 17137

-- =============================================
CREATE     PROCEDURE [dbo].[GetSupplierOwnershipListRM]
    @RequestSupplierIdentificationID INT
   ,@MasterSupplierIdentificationID INT
AS
    BEGIN
        SET NOCOUNT ON;
		SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;

		DECLARE @Ownership TABLE
			([OwnerhsipID] INT
			,[RequestOwnershipID] INT
			,[MasterOwnershipID] INT
			,[SupplierIdentificationID] INT
			,[IsActive] bit	
			,[IDTypeID] int	
			,[IDType] VARCHAR(60)
			,[IDNumber] VARCHAR(50)
			,[SAIDNumber] VARCHAR(50)
			,[ForeignIDNUmber] VARCHAR(50)
			,[ForeignPassportNumber] VARCHAR(50)
			,[WorkPermitNumber]  VARCHAR(50)
			,[Surname] VARCHAR(500)
			,[Name] VARCHAR(500)
			,[DirectorType] VARCHAR(500)
			,[DirectorStatusID] INT
			,[DirectorStatus] VARCHAR(50)
			,[AppointmentDate] DATETIME	
			,[RequestStatus]  VARCHAR(50)
			,[CanDelete] BIT
			,[RequestID] INT
			,[EditUserID] INT
			,[LastValidationDate] DATETIME
			,[GovernmentEmployee] BIT NUll
			,[Restricted] BIT NULL
			,[RestrictionType] VARCHAR(50)
			,[SuburbName]  varchar(500)
			,[SuburbID] int null
			,[IsSIImport] bit null
			,[IsOwner] bit null
			,[CellphoneNumber] varchar(50)
			,[Email]  varchar(50)
			,[GenderID] int null
			,[EthnicGroupID] int null
			,[OwnershipPercentage] numeric(18, 2)
			,SACompanyRegistrationNumber varchar(50)
			,SATrustNumber varchar(50)
			,NonProfitOrganisationNumber varchar(50)
			,CIPCOriginalNumber varchar(50)
			,ForceNumber varchar(50)
			,IDMilitaryNumber varchar(50)
			,DoctorsName varchar(500)
			,DoctorsSurname varchar(500)
			,PracticeNumber varchar(50)
			,DateIssued  DATETIME 
			,DRDateIssued  DATETIME);
		
		INSERT INTO @Ownership
		SELECT DISTINCT
			 A.[RequestOwnershipID] [OwnerhsipID]
			,A.[RequestOwnershipID]
			,ISNULL(a.[MasterOwnershipID], 0) [MasterOwnershipID]
			,H.[RequestSupplierIdentificationID] [SupplierIdentificationID]
			,A.[IsActive]
			,A.[IDTypeID]
			,B.[Name] [IDType]
			,A.[IDNumber]
			,A.[SAIDNumber]
			,A.[ForeignIDNUmber]
			,A.[ForeignPassportNumber]
			,A.[WorkPermitNumber]
			,A.[Surname]
			,A.[Name]
			,(SELECT STUFF((SELECT 
			',' + Y.[Name]
			FROM [dbo].[RequestOwnershipDirectorType] Z
			INNER JOIN [dbo].[MDDirectorType] Y ON Y.[DirectorTypeID] = Z.[DirectorTypeID]
			WHERE Z.[RequestOwnershipID] = A.[RequestOwnershipID]
			GROUP BY Y.[Name]
			ORDER BY Y.[Name]
			FOR XML PATH('')), 1, 1, '')) [DirectorType]
			,E.[DirectorStatusID] [DirectorStatusID]
			,E.[Name] [DirectorStatus]
			,A.[AppointmentDate]
			,J.[Name] [RequestStatus]
			,iif(A.[IsSIImport] = 0, CAST(1 AS BIT), CAST(0 AS BIT) ) [CanDelete]
			,G.[RequestID]
			,A.[EditUserID]
			,A.[LastValidationDate]
			,(SELECT TOP 1 CASE WHEN RSF.Value IS NULL THEN 0 ELSE RSF.Value END 
				FROM [dbo].[RequestSupplierFlag] RSF WITH(NOLOCK)
				INNER JOIN [dbo].[MDSupplierFlag] MDF WITH(NOLOCK)
				ON RSF.SupplierFlagTypeID = MDF.SupplierFlagID
				AND RSF.SubsetID = 6 AND RSF.SupplierFlagTypeID = 1
				WHERE RSF.RequestSubsetID = A.RequestOwnershipID) AS GovernmentEmployee
			,(SELECT TOP 1 RSF.Value 
				FROM [dbo].[RequestSupplierFlag] RSF WITH(NOLOCK)
				INNER JOIN [dbo].[MDSupplierFlag] MDF WITH(NOLOCK)
				ON RSF.SupplierFlagTypeID = MDF.SupplierFlagID
				and MDF.SupplierFlagID = 2 
				WHERE RSF.MasterSubsetID = @MasterSupplierIdentificationID
				ORDER BY RSF.CreatedDate DESC) AS Restricted,
				(SELECT TOP 1 a.Name
					 from MDSupplierRestrictionType a
					inner join SupplierRestriction b on b.MDSupplierRestrictionTypeID = a.MDSupplierRestrictionTypeID
					inner join MasterSupplierIdentification msi on msi.SupplierNumber = b.SupplierNumber
					where msi.MasterSupplierIdentificationID = @MasterSupplierIdentificationID
					ORDER BY b.CreatedDate ASC) AS RestrictionType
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
			,SATrustNumber
			,NonProfitOrganisationNumber
			,CIPCOriginalNumber
			,ISNULL(ForceNumber ,'') AS ForceNumber
			,ISNULL(IDMilitaryNumber ,'') AS IDMilitaryNumber
			,ISNULL(DoctorsName ,'') AS DoctorsName
			,ISNULL(DoctorsSurname ,'') AS DoctorsSurname
			,ISNULL(PracticeNumber,'') AS PracticeNumber
			,ISNULL(DateIssued ,'1900-01-01 00:00:00.000') AS  DateIssued   
			,ISNULL(DRDateIssued,'1900-01-01 00:00:00.000') AS DRDateIssued
		FROM [dbo].[LinkRequestSupplierOwnership] H WITH (NOLOCK)
		INNER JOIN [dbo].[RequestOwnership] A WITH (NOLOCK) ON A.[RequestOwnershipID] = H.[RequestOwnershipID]
		INNER JOIN [dbo].[LinkRequestOwnership] F ON F.[RequestOwnershipID] = H.[RequestOwnershipID]
		INNER JOIN [dbo].[RequestDetail] G ON G.[RequestDetailID] = F.[RequestDetailID]
		INNER JOIN [dbo].[Request] I ON I.[RequestID] = G.[RequestID]
										AND I.[RequestStateID] <> 5
		INNER JOIN [dbo].[MDRequestState] J ON J.[RequestStateID] = G.[RequestStateID]
		INNER JOIN [dbo].[MDIDType] B WITH (NOLOCK) ON B.[IDTypeID] = A.[IDTypeID]
		INNER JOIN [dbo].[MDDirectorStatus] E WITH (NOLOCK) ON A.[DirectorStatusID] = E.[DirectorStatusID]
		WHERE 
			H.[RequestSupplierIdentificationID] = @RequestSupplierIdentificationID;
	
		INSERT INTO @Ownership
		SELECT DISTINCT
			 A.[MasterOwnershipID] [OwnershipID]
			,0 [RequestOwnershipID]
			,A.[MasterOwnershipID]
			,E.[MasterSupplierID] [SupplierIdenticficationID]
			,A.[IsActive]
			,A.[IDTypeID]
			,B.[Name] [IDType]
			,A.[IDNumber]
			,A.[SAIDNumber]
			,A.[ForeignIDNUmber]
			,A.[ForeignPassportNumber]
			,A.[WorkPermitNumber]
			,A.[Surname]
			,A.[Name]
			,(SELECT STUFF((SELECT 
						',' + Y.[Name]
						FROM [dbo].[MasterOwnershipDirectorType] Z
						INNER JOIN [dbo].[MDDirectorType] Y ON Y.[DirectorTypeID] = Z.[DirectorTypeID]
						WHERE Z.[MasterOwnershipID] = A.[MasterOwnershipID]
						GROUP BY Y.[Name]
						ORDER BY Y.[Name]
						FOR XML PATH('')), 1, 1, '')) [DirectorType]
			,D.[DirectorStatusID] [DirectorStatusID]
			,D.[Name] [DirectorStatus]
			,A.[AppointmentDate]
			,iif(A.[IsActive] = 1, 'Active', 'Inactive' ) [RequestStatus]
			,CAST(0 AS BIT) [CanDelete]
			,0 [RequestID]
			,A.[EditUserID]
			,A.[LastValidationDate]
			,(SELECT TOP 1 CASE WHEN MSF.Value IS NULL THEN 0 ELSE MSF.Value END 
				FROM [dbo].[MasterSupplierFlag] MSF WITH(NOLOCK)
				INNER JOIN [dbo].[MDSupplierFlag] MDF WITH(NOLOCK)
				ON MSF.SupplierFlagTypeID = MDF.SupplierFlagID
				AND MSF.SubsetID = 6 AND MSF.SupplierFlagTypeID = 1
				Where MSF.MasterSubsetID = A.MasterOwnershipID) AS GovernmentEmployee
			,(SELECT TOP 1 RSF.Value 
				FROM [dbo].[MasterSupplierFlag] RSF WITH(NOLOCK)
				INNER JOIN [dbo].[MDSupplierFlag] MDF WITH(NOLOCK)
				ON RSF.SupplierFlagTypeID = MDF.SupplierFlagID
				and MDF.SupplierFlagID = 2 
				WHERE RSF.MasterSubsetID = @MasterSupplierIdentificationID
				ORDER BY RSF.CreatedDate ASC) AS Restricted,
				ISNULL((SELECT TOP 1 a.Name
					 from MDSupplierRestrictionType a
					inner join SupplierRestriction b on b.MDSupplierRestrictionTypeID = a.MDSupplierRestrictionTypeID
					inner join MasterSupplierIdentification msi on msi.SupplierNumber = b.SupplierNumber
					where msi.MasterSupplierIdentificationID = @MasterSupplierIdentificationID
					ORDER BY b.CreatedDate ASC),'')  AS RestrictionType,
			 ISNULL((SELECT DISTINCT FT_TBL.[SuburbName] + ', ' + FT_TBL.[CityName]  FROM vFTSMDLocalityXML AS FT_TBL WHERE [FT_TBL].[SuburbID] = A.SuburbID), '') AS SuburbName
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
			,ISNULL(ForceNumber ,'') AS ForceNumber
			,ISNULL(IDMilitaryNumber ,'') AS IDMilitaryNumber
			,ISNULL(DoctorsName ,'') AS DoctorsName
			,ISNULL(DoctorsSurname ,'') AS DoctorsSurname
			,ISNULL(PracticeNumber,'') AS PracticeNumber
			,ISNULL(DateIssued ,'1900-01-01 00:00:00.000') AS  DateIssued   
			,ISNULL(DRDateIssued,'1900-01-01 00:00:00.000') AS DRDateIssued
		FROM [LinkMasterSupplierOwnership] E WITH(NOLOCK)
		INNER JOIN [dbo].[MasterOwnership] A WITH (NOLOCK) ON A.[MasterOwnershipID] = E.[MasterOwnershipID]
		INNER JOIN [dbo].[MDIDType] B WITH (NOLOCK) ON B.[IDTypeID] = a.[IDTypeID]
		INNER JOIN [dbo].[MDDirectorStatus] d WITH (NOLOCK) ON d.[DirectorStatusID] = a.[DirectorStatusID]
		WHERE 
			E.[MasterSupplierID] = @MasterSupplierIdentificationID 
			AND E.[MasterOwnershipID] NOT IN (SELECT [MasterOwnershipID] FROM @Ownership);
	
		SELECT  
		    [OwnerhsipID]
		   ,[RequestOwnershipID]
		   ,[MasterOwnershipID]
		   ,[SupplierIdentificationID]
		   ,[IsActive]
		   ,[IDTypeID]
		   ,[IDType]
		   ,[IDNumber]
		   ,[SAIDNumber]
		   ,[ForeignIDNUmber]
		   ,[ForeignPassportNumber]
		   ,[WorkPermitNumber]
		   ,[Surname]
		   ,[Name]
		   ,[DirectorType]
		   ,[DirectorStatusID]
		   ,[DirectorStatus]
		   ,[AppointmentDate]
		   ,[RequestStatus]
		   ,[CanDelete]
		   ,[RequestID]
		   ,[EditUserID]
		   ,[LastValidationDate]
		   ,CAST((CASE WHEN [GovernmentEmployee] IS NULL THEN 0 ELSE [GovernmentEmployee] END) AS BIT) AS [GovernmentEmployee]
		   ,CAST((CASE WHEN [Restricted] IS NULL THEN 0 ELSE [Restricted] END) AS BIT) AS [Restricted]
		   ,(CASE WHEN [Restricted] = 1 THEN 'true' ELSE 'false' END) AS [IsRestrictedSupplier]
		   ,(CASE WHEN [DirectorStatusID] = 1 AND [Restricted] = 1 THEN 'true'ELSE 'false' END) AS [IsRestrictedDirector]
		   ,[RestrictionType]
		   ,[SupplierIdentificationID]
		   ,[SuburbName]
		   ,[SuburbID]
			,[IsSIImport]
			,[IsOwner]
			,[CellphoneNumber]
			,[Email]
			,[GenderID]
			,[EthnicGroupID]
			,[OwnershipPercentage]
			,[SACompanyRegistrationNumber]
			,SATrustNumber 
			,NonProfitOrganisationNumber
			,CIPCOriginalNumber
			,ISNULL(ForceNumber ,'') AS ForceNumber
			,ISNULL(IDMilitaryNumber ,'') AS IDMilitaryNumber
			,ISNULL(DoctorsName ,'') AS DoctorsName
			,ISNULL(DoctorsSurname ,'') AS DoctorsSurname
			,ISNULL(PracticeNumber,'') AS PracticeNumber
			,ISNULL(DateIssued ,'1900-01-01 00:00:00.000') AS  DateIssued
			,ISNULL(DRDateIssued,'1900-01-01 00:00:00.000') AS DRDateIssued
		FROM @Ownership;
    END
GO

USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[SSISOosConflictOfInterest]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		<Author,,Name> Thuli Chamane
-- Create date: <Create Date,,>2016-08-18
-- Description:	<Description,,>Determine if master data should be created 
-- exec SSISOosConflictOfInterest
-- =============================================
CREATE PROCEDURE[dbo].[SSISOosConflictOfInterest]
	
AS
	BEGIN

		 		SET transaction isolation level read uncommitted;


	DECLARE @NETWORK TABLE (
	MasterSupplierIdentificationID INT NOT NULL,
	SupplierRegistrationSecurityNumber  VARCHAR(50),
	SupplierNumber	VARCHAR(11)  NULL,
	IsAssociated	INT NOT NULL,
	IsActive	     VARCHAR(50),	
	SupplierStateID	 INT NOT NULL,
	MasterSupplierDetailID INT NOT NULL,
	SupplierClassificationID INT NOT NULL,
	SupplierSubClassificationID	 INT NOT NULL,
	GovernmentTypeID INT NOT NULL,	
	IDTypeID INT NOT NULL,
	CountryOfOriginID	INT NOT NULL,
	LegalName  VARCHAR(500) NULL,
	TradingName	VARCHAR(500) NULL,
	SAIDNumber	 VARCHAR(50) NULL,
	ForeignIDNumber		 VARCHAR(50) NULL,
	ForeignPassportNumber	 VARCHAR(50) NULL,	
	WorkPermitNumber		 VARCHAR(50) NULL,
	SACompanyNumber		 VARCHAR(50) NULL,
	ForeignCompanyRegistrationNumber		 VARCHAR(50) NULL,
	InternationalSecuritiesIdentificationNumber		 VARCHAR(50) NULL,
	SATrustRegistrationNumber		 VARCHAR(50) NULL,
	ForeignTrustRegistrationNumber		 VARCHAR(50) NULL,
	AccountingOfficerInternalIdentificationNumber		 VARCHAR(50) NULL,	
	NonProfitOrganisationNumber		 VARCHAR(50) NULL,
	MasterOwnershipID	INT NOT NULL,
	IsRegistered	INT  NULL,
	CountryID	INT NOT NULL,
	OwnershipIDTypeID	INT NOT NULL,
	DirectorStatusID	INT NOT NULL,
	OwnershipSAIDNumber			 VARCHAR(50) NULL,	
	OwnershipForeignIDNUmber       VARCHAR(50) NULL,	
	OwnershipForeignPassportNumber  VARCHAR(50) NULL,	
	OwnershipWorkPermitNumber       VARCHAR(50) NULL,	
	Name							VARCHAR(500) NULL,
	Surname				VARCHAR(500) NULL,
	DirectorType        VARCHAR(500) NULL,
	GovermentEmployee VARCHAR(500) NULL,
	GovermentEmployeeDepartment VARCHAR(500),
	IdentificationNumberReceived  VARCHAR(50) NULL
	 )


	 --INSERT DATA--
	insert into @NETWORK (MasterSupplierIdentificationID,
	SupplierRegistrationSecurityNumber,
	SupplierNumber,	
	IsAssociated,	
	ISACTIVE,	
	SupplierStateID,	
	MasterSupplierDetailID,
	SupplierClassificationID,
	SupplierSubClassificationID	,
	GovernmentTypeID,
	IDTypeID,
	CountryOfOriginID,	
	LegalName,
	TradingName,	
	SAIDNumber,	
	ForeignIDNumber,
	ForeignPassportNumber,	
	WorkPermitNumber,	
	SACompanyNumber,	
	ForeignCompanyRegistrationNumber,	
	InternationalSecuritiesIdentificationNumber,
	SATrustRegistrationNumber,	
	ForeignTrustRegistrationNumber,	
	AccountingOfficerInternalIdentificationNumber,			
	NonProfitOrganisationNumber,	
	MasterOwnershipID,
	IsRegistered,	
	CountryID,	
	OwnershipIDTypeID,	
	DirectorStatusID,		
	OwnershipSAIDNumber,	
	OwnershipForeignIDNUmber,	
	OwnershipForeignPassportNumber,	
	OwnershipWorkPermitNumber,	
	Name,	
	Surname,
	DirectorType,
	IdentificationNumberReceived
	)

	SELECT distinct msi.MasterSupplierIdentificationID,
	msi.SupplierRegistrationSecurityNumber,
	msi.SupplierNumber,
	msi.IsAssociated,
	CASE WHEN msi.IsActive = 0 THEN 'No' WHEN msi.IsActive = 1 THEN 'Yes' END AS ISACTIVE,	
	msi.SupplierStateID,	
	msd.MasterSupplierDetailID,
	msd.SupplierClassificationID,
	msd.SupplierSubClassificationID,
	msd.GovernmentTypeID,	
	msd.IDTypeID,
	msd.CountryOfOriginID,	
	msd.LegalName,
	msd.TradingName,	
	msd.SAIDNumber,	
	msd.ForeignIDNumber,	
	msd.ForeignPassportNumber,	
	msd.WorkPermitNumber,	
	msd.SACompanyNumber,	
	msd.ForeignCompanyRegistrationNumber,	
	msd.InternationalSecuritiesIdentificationNumber,	
	msd.SATrustRegistrationNumber,	
	msd.ForeignTrustRegistrationNumber,	
	msd.AccountingOfficerInternalIdentificationNumber,	
	msd.NonProfitOrganisationNumber,	
	mo.MasterOwnershipID,	
	mo.IsRegistered,	
	mo.CountryID,	
	mo.IDTypeID,	
	mo.DirectorStatusID,		
	mo.SAIDNumber,	
	mo.ForeignIDNUmber,	
	mo.ForeignPassportNumber,	
	mo.WorkPermitNumber,	
	mo.Name,	
	mo.Surname,
	(SELECT STUFF((SELECT 
					',' + Y.[Name]
					FROM [dbo].[MasterOwnershipDirectorType] Z
					INNER JOIN [dbo].[MDDirectorType] Y ON Y.[DirectorTypeID] = Z.[DirectorTypeID]
					WHERE Z.[MasterOwnershipID] = mo.[MasterOwnershipID]
					GROUP BY Y.[Name]
					ORDER BY Y.[Name]
					FOR XML PATH('')), 1, 1, '')) AS [DirectorType],
	COI.OosForeignIDNumber AS InputNumber
	from MasterSupplierIdentification msi
	inner join MasterSupplierDetail msd on msi.MasterSupplierIdentificationID = msd.MasterSupplierDetailID 
	AND msd.SupplierClassificationID not in (5,6) and msd.SupplierSubClassificationID in (1,2,3,4,5,6,7,8,9,10,11,12,13,14,16,17,18,19,20,21,22,23,24,25,26,27,28,62) 
	inner join LinkMasterSupplierOwnership lmso on lmso.MasterSupplierID = msi.MasterSupplierIdentificationID
	INNER JOIN MasterOwnership mo ON mo.MasterOwnershipID = lmso.MasterOwnershipID
	INNER JOIN SSISConflictOfInterest coi ON 
	(msd.ForeignIDNumber = COI.OosForeignIDNumber
	OR mo.ForeignIDNUmber = COI.OosForeignIDNumber)

	UNION

	SELECT distinct msi.MasterSupplierIdentificationID,
	msi.SupplierRegistrationSecurityNumber,
	msi.SupplierNumber,
	msi.IsAssociated,
	CASE WHEN msi.IsActive = 0 THEN 'No' WHEN msi.IsActive = 1 THEN 'Yes' END AS ISACTIVE,	
	msi.SupplierStateID,	
	msd.MasterSupplierDetailID,
	msd.SupplierClassificationID,
	msd.SupplierSubClassificationID,
	msd.GovernmentTypeID,	
	msd.IDTypeID,
	msd.CountryOfOriginID,	
	msd.LegalName,
	msd.TradingName,	
	msd.SAIDNumber,	
	msd.ForeignIDNumber,	
	msd.ForeignPassportNumber,	
	msd.WorkPermitNumber,	
	msd.SACompanyNumber,	
	msd.ForeignCompanyRegistrationNumber,	
	msd.InternationalSecuritiesIdentificationNumber,	
	msd.SATrustRegistrationNumber,	
	msd.ForeignTrustRegistrationNumber,	
	msd.AccountingOfficerInternalIdentificationNumber,	
	msd.NonProfitOrganisationNumber,	
	mo.MasterOwnershipID,	
	mo.IsRegistered,	
	mo.CountryID,	
	mo.IDTypeID as OwnershipIDTypeID,	
	mo.DirectorStatusID,		
	mo.SAIDNumber as OwnershipSAIDNumber,	
	mo.ForeignIDNUmber as OwnershipForeignIDNUmber,	
	mo.ForeignPassportNumber as OwnershipForeignPassportNumber,	
	mo.WorkPermitNumber as OwnershipWorkPermitNumber,	
	mo.Name,	
	mo.Surname,
	(SELECT STUFF((SELECT 
					',' + Y.[Name]
					FROM [dbo].[MasterOwnershipDirectorType] Z
					INNER JOIN [dbo].[MDDirectorType] Y ON Y.[DirectorTypeID] = Z.[DirectorTypeID]
					WHERE Z.[MasterOwnershipID] = mo.[MasterOwnershipID]
					GROUP BY Y.[Name]
					ORDER BY Y.[Name]
					FOR XML PATH('')), 1, 1, '')) AS [DirectorType],
	COI.OosIDNumber
	from MasterSupplierIdentification msi
	inner join MasterSupplierDetail msd on msi.MasterSupplierIdentificationID = msd.MasterSupplierDetailID
	AND msd.SupplierClassificationID not in (5,6) and msd.SupplierSubClassificationID in (1,2,3,4,5,6,7,8,9,10,11,12,13,14,16,17,18,19,20,21,22,23,24,25,26,27,28,62)
	inner join LinkMasterSupplierOwnership lmso on lmso.MasterSupplierID = msi.MasterSupplierIdentificationID
	INNER JOIN MasterOwnership mo ON mo.MasterOwnershipID = lmso.MasterOwnershipID
	INNER JOIN SSISConflictOfInterest coi ON 
	( msd.SAIDNumber = COI.OosIDNumber
	OR mo.SAIDNumber = COI.OosIDNumber
	)

	UNION

	SELECT distinct msi.MasterSupplierIdentificationID,
	msi.SupplierRegistrationSecurityNumber,
	msi.SupplierNumber,
	msi.IsAssociated,
	CASE WHEN msi.IsActive = 0 THEN 'No' WHEN msi.IsActive = 1 THEN 'Yes' END AS ISACTIVE,	
	msi.SupplierStateID,	
	msd.MasterSupplierDetailID,
	msd.SupplierClassificationID,
	msd.SupplierSubClassificationID,
	msd.GovernmentTypeID,	
	msd.IDTypeID,
	msd.CountryOfOriginID,	
	msd.LegalName,
	msd.TradingName,	
	msd.SAIDNumber,	
	msd.ForeignIDNumber,	
	msd.ForeignPassportNumber,	
	msd.WorkPermitNumber,	
	msd.SACompanyNumber,	
	msd.ForeignCompanyRegistrationNumber,	
	msd.InternationalSecuritiesIdentificationNumber,	
	msd.SATrustRegistrationNumber,	
	msd.ForeignTrustRegistrationNumber,	
	msd.AccountingOfficerInternalIdentificationNumber,	
	msd.NonProfitOrganisationNumber,	
	mo.MasterOwnershipID,	
	mo.IsRegistered,	
	mo.CountryID,	
	mo.IDTypeID as OwnershipIDTypeID,	
	mo.DirectorStatusID,		
	mo.SAIDNumber as OwnershipSAIDNumber,	
	mo.ForeignIDNUmber as OwnershipForeignIDNUmber,	
	mo.ForeignPassportNumber as OwnershipForeignPassportNumber,	
	mo.WorkPermitNumber as OwnershipWorkPermitNumber,	
	mo.Name,	
	mo.Surname,
	(SELECT STUFF((SELECT 
					',' + Y.[Name]
					FROM [dbo].[MasterOwnershipDirectorType] Z
					INNER JOIN [dbo].[MDDirectorType] Y ON Y.[DirectorTypeID] = Z.[DirectorTypeID]
					WHERE Z.[MasterOwnershipID] = mo.[MasterOwnershipID]
					GROUP BY Y.[Name]
					ORDER BY Y.[Name]
					FOR XML PATH('')), 1, 1, '')) AS [DirectorType],
	COI.OosForeignPassportNumber 
	from MasterSupplierIdentification msi
	inner join MasterSupplierDetail msd on msi.MasterSupplierIdentificationID = msd.MasterSupplierDetailID 
	AND msd.SupplierClassificationID not in (5,6) and msd.SupplierSubClassificationID in (1,2,3,4,5,6,7,8,9,10,11,12,13,14,16,17,18,19,20,21,22,23,24,25,26,27,28,62)
	inner join LinkMasterSupplierOwnership lmso on lmso.MasterSupplierID = msi.MasterSupplierIdentificationID
	INNER JOIN MasterOwnership mo ON mo.MasterOwnershipID = lmso.MasterOwnershipID
	INNER JOIN SSISConflictOfInterest coi ON 
	(msd.ForeignPassportNumber = COI.OosForeignPassportNumber
	OR mo.ForeignPassportNumber =COI.OosForeignPassportNumber
	)

	UNION

	SELECT distinct msi.MasterSupplierIdentificationID,
	msi.SupplierRegistrationSecurityNumber,
	msi.SupplierNumber,
	msi.IsAssociated,
	CASE WHEN msi.IsActive = 0 THEN 'No' WHEN msi.IsActive = 1 THEN 'Yes' END AS ISACTIVE,	
	msi.SupplierStateID,	
	msd.MasterSupplierDetailID,
	msd.SupplierClassificationID,
	msd.SupplierSubClassificationID,
	msd.GovernmentTypeID,	
	msd.IDTypeID,
	msd.CountryOfOriginID,	
	msd.LegalName,
	msd.TradingName,	
	msd.SAIDNumber,	
	msd.ForeignIDNumber,	
	msd.ForeignPassportNumber,	
	msd.WorkPermitNumber,	
	msd.SACompanyNumber,	
	msd.ForeignCompanyRegistrationNumber,	
	msd.InternationalSecuritiesIdentificationNumber,	
	msd.SATrustRegistrationNumber,	
	msd.ForeignTrustRegistrationNumber,	
	msd.AccountingOfficerInternalIdentificationNumber,	
	msd.NonProfitOrganisationNumber,	
	mo.MasterOwnershipID,	
	mo.IsRegistered,	
	mo.CountryID,	
	mo.IDTypeID as OwnershipIDTypeID,	
	mo.DirectorStatusID,		
	mo.SAIDNumber as OwnershipSAIDNumber,	
	mo.ForeignIDNUmber as OwnershipForeignIDNUmber,	
	mo.ForeignPassportNumber as OwnershipForeignPassportNumber,	
	mo.WorkPermitNumber as OwnershipWorkPermitNumber,	
	mo.Name,	
	mo.Surname,
	(SELECT STUFF((SELECT 
					',' + Y.[Name]
					FROM [dbo].[MasterOwnershipDirectorType] Z
					INNER JOIN [dbo].[MDDirectorType] Y ON Y.[DirectorTypeID] = Z.[DirectorTypeID]
					WHERE Z.[MasterOwnershipID] = mo.[MasterOwnershipID]
					GROUP BY Y.[Name]
					ORDER BY Y.[Name]
					FOR XML PATH('')), 1, 1, '')) AS [DirectorType],
	COI.OosWorkPermitNumber
	from MasterSupplierIdentification msi
	inner join MasterSupplierDetail msd on msi.MasterSupplierIdentificationID = msd.MasterSupplierDetailID 
	AND msd.SupplierClassificationID not in (5,6) and msd.SupplierSubClassificationID in (1,2,3,4,5,6,7,8,9,10,11,12,13,14,16,17,18,19,20,21,22,23,24,25,26,27,28,62)
	inner join LinkMasterSupplierOwnership lmso on lmso.MasterSupplierID = msi.MasterSupplierIdentificationID
	INNER JOIN MasterOwnership mo ON mo.MasterOwnershipID = lmso.MasterOwnershipID
	INNER JOIN SSISConflictOfInterest coi ON 
	(msd.WorkPermitNumber = COI.OosWorkPermitNumber
	OR mo.WorkPermitNumber = COI.OosWorkPermitNumber)



	Declare @Totalcount INT
	set @Totalcount = (select COUNT(*) from @NETWORK)
		UPDATE @NETWORK set GovermentEmployee = 'No' , GovermentEmployeeDepartment = 'Not a government employee'

		Select distinct msf.MasterSupplierFlagID, msf.SubsetID,msf.SupplierFlagTypeID,msf.MasterSubsetID,
						(
							Select  ST1.Department + '; ' AS [text()]
							From MasterGovEmployeeDepartment ST1
							Where ST1.MasterSupplierFlagID = ST2.MasterSupplierFlagID
							ORDER BY ST1.MasterSupplierFlagID
							For XML PATH ('')
						) Department
						into #test
					From MasterSupplierFlag MSF 
					left jOIN MasterGovEmployeeDepartment ST2
					ON  msf.MasterSupplierFlagID = ST2.MasterSupplierFlagID
					AND msf.SubsetID = 6
					Inner join MasterOwnership mop
					on msf.MasterSubsetID = mop.MasterOwnershipID
					and msf.SupplierFlagTypeID = 1
					and Department is not null
					inner join @Network z on mop.MasterOwnershipID = z.MasterOwnershipID
					INNER JOIN SSISConflictOfInterest coi ON 
					 (mop.SAIDNumber =  coi.OosIDNumber 
					or mop.ForeignIDNUmber = coi.OosForeignIDNumber
					or mop.ForeignPassportNumber = coi.OosForeignPassportNumber
					or mop.WorkPermitNumber = coi.OosWorkPermitNumber)


	UPDATE a
	SET a.GovermentEmployeeDepartment = b.Department,
		a.GovermentEmployee = 'Yes'
	FROM @NETWORK a
	INNER JOIN #test b on a.MasterOwnershipID = b.MasterSubsetID and b.Department <> 'Not a government employee'


					SELECT DISTINCT SupplierNumber AS [Supplier Number]
								   ,a.IsActive AS       [Is Supplier Active] 
								   ,b.name AS         [Supplier Classification]
								   ,c.name AS         [Supplier Sub Classification]
								   ,'NULLNULLNULLNULLNULLNULLNULLNULL' AS           [Supplier Registration Number]
								   ,a.LegalName AS [Legal Name]
								   ,a.TradingName AS [Trading Name]
								   ,a.name +' '+a.surname AS Director
								   ,'NULLNULLNULLNULLNULLNULLNULLNULL'      AS  [Director Identification Number]
								   ,a.directortype AS [Position Held]
								   ,a.GovermentEmployeeDepartment	
								   ,a.IdentificationNumberReceived
					Into		#NETWORKA
					FROM 		  @NETWORK  a
					INNER JOIN    MDSupplierClassification B
							ON	  b.SupplierClassificationID = a.SupplierClassificationID
					INNER JOIN    MDSupplierSubClassification c
							ON	  c.SupplierSubClassificationID = a.SupplierSubClassificationID
					INNER JOIN    MDGovernmentType d
							ON	  d.GovernmentTypeID = a.GovernmentTypeID
					WHERE GovermentEmployeeDepartment  NOT IN( 'Not a government employee') 
					ORDER BY IdentificationNumberReceived 
	
	update a set a.[Supplier Registration Number] = b.SACompanyNumber  from #NETWORKA a inner join @NETWORK b on a.[Supplier Number] = b.SupplierNumber and a.IdentificationNumberReceived = b.IdentificationNumberReceived
	update a set a.[Supplier Registration Number] = b.SAIDNumber  from #NETWORKA a inner join @NETWORK b on a.[Supplier Number] = b.SupplierNumber and a.IdentificationNumberReceived = b.IdentificationNumberReceived and a.[Supplier Registration Number] is null
	update a set a.[Supplier Registration Number] = b.NonProfitOrganisationNumber  from #NETWORKA a inner join @NETWORK b on a.[Supplier Number] = b.SupplierNumber and a.IdentificationNumberReceived = b.IdentificationNumberReceived and a.[Supplier Registration Number] is null
	update a set a.[Supplier Registration Number] = b.SATrustRegistrationNumber  from #NETWORKA a inner join @NETWORK b on a.[Supplier Number] = b.SupplierNumber and a.IdentificationNumberReceived = b.IdentificationNumberReceived and a.[Supplier Registration Number] is null	
	update a set a.[Supplier Registration Number] = b.ForeignCompanyRegistrationNumber  from #NETWORKA a inner join @NETWORK b on a.[Supplier Number] = b.SupplierNumber and a.IdentificationNumberReceived = b.IdentificationNumberReceived and a.[Supplier Registration Number] is null
	update a set a.[Supplier Registration Number] = b.ForeignTrustRegistrationNumber  from #NETWORKA a inner join @NETWORK b on a.[Supplier Number] = b.SupplierNumber and a.IdentificationNumberReceived = b.IdentificationNumberReceived and a.[Supplier Registration Number] is null
	update a set a.[Supplier Registration Number] = b.ForeignPassportNumber  from #NETWORKA a inner join @NETWORK b on a.[Supplier Number] = b.SupplierNumber and a.IdentificationNumberReceived = b.IdentificationNumberReceived and a.[Supplier Registration Number] is null
	update a set a.[Supplier Registration Number] = b.ForeignIDNumber  from #NETWORKA a inner join @NETWORK b on a.[Supplier Number] = b.SupplierNumber and a.IdentificationNumberReceived = b.IdentificationNumberReceived and a.[Supplier Registration Number] is null

	update a set a.[Director Identification Number] = b.OwnershipSAIDNumber  from #NETWORKA a inner join @NETWORK b on a.[Supplier Number] = b.SupplierNumber and  a.IdentificationNumberReceived = b.IdentificationNumberReceived and a.Director = b.name +' '+b.surname
	update a set a.[Director Identification Number] = b.OwnershipForeignIDNUmber  from #NETWORKA a inner join @NETWORK b on a.[Supplier Number] = b.SupplierNumber and  a.IdentificationNumberReceived = b.IdentificationNumberReceived and a.Director = b.name +' '+b.surname and [Director Identification Number] is null
	update a set a.[Director Identification Number] = b.OwnershipForeignPassportNumber  from #NETWORKA a inner join @NETWORK b on a.[Supplier Number] = b.SupplierNumber and  a.IdentificationNumberReceived = b.IdentificationNumberReceived and a.Director = b.name +' '+b.surname and [Director Identification Number] is null
	update a set a.[Director Identification Number] = b.OwnershipWorkPermitNumber  from #NETWORKA a inner join @NETWORK b on a.[Supplier Number] = b.SupplierNumber and  a.IdentificationNumberReceived = b.IdentificationNumberReceived and a.Director = b.name +' '+b.surname and [Director Identification Number] is null


	select  
			[Supplier Number]
			,[Is Supplier Active] 
			,[Supplier Classification]
			,[Supplier Sub Classification]
			,[Supplier Registration Number]
			,[Legal Name]
			,[Trading Name]
			,Director
			,[Director Identification Number]
			,[Position Held]
			,GovermentEmployeeDepartment	
			,IdentificationNumberReceived
	from #NETWORKA
	where IdentificationNumberReceived = [Director Identification Number]

    END

GO

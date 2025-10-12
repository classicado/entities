USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetSupplierComplianceStatus]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
--=============================================
-- Author:		Phumudzo Mamphaga
-- Description:	RPTGetSiFlag
-- =============================================
create    PROCEDURE  [dbo].[GetSupplierComplianceStatus]--'MAAA0000125','6f497363-8dad-4706-9cf4-cea15d52f62b'
(
	@SupplierNumber varchar(20) = '',
	@RFQCODE uniqueidentifier
)
AS
BEGIN
	SET NOCOUNT ON;

			-- Get Supplier Identification ID --
        DECLARE @SupplierIdentificationID INT;
        SELECT
            @SupplierIdentificationID = [MasterSupplierIdentificationID]
        FROM
            [dbo].[MasterSupplierIdentification] WITH (NOLOCK)
        WHERE
            [SupplierNumber] = @SupplierNumber;

DECLARE  @TempSI   table (MasterSupplierIdentificationID INT NULL,
					RestrictedSupplier VARCHAR(800) NULL,
					RestrictedDirector VARCHAR(800) NULL,
					RestrictionReason VARCHAR(800) NULL,
					RestrictionLastVerificationDate DATETIME NULL,
					GovernmentEmployee VARCHAR(800) NULL,	
					Department VARCHAR(800) NULL,
					LastVerificationDate DATETIME NULL)

insert into @TempSI (MasterSupplierIdentificationID,
					RestrictedSupplier,
					RestrictedDirector,
					RestrictionReason,
					RestrictionLastVerificationDate,
					GovernmentEmployee,	
					Department,
					LastVerificationDate)
 EXEC [RPTGetSiFlagForRFQ] @SupplierIdentificationID

 Declare @RFQID int;
 select top 1 @RFQID = RFQID from RFQ where CSDRFQCode = @RFQCODE;

DECLARE @MasterSupplierIdentificationID int 

   SELECT
            @MasterSupplierIdentificationID = MasterSupplierIdentificationID
	FROM @TempSI



 DECLARE @TempAddressList TABLE 
        ([RequestAddressID] INT
        ,[MasterAddressID] INT
        ,[AddressTypeID] INT
        ,[ProvinceID] INT
        ,[DistrictID] INT
        ,[WardID] INT
        ,[EditUserID] INT
        ,[IsPreferred] BIT
        ,[IsActive] BIT
        ,[SameAsPostal] BIT
        ,[SameAsPayment] BIT
        ,[SameAsPhysical] BIT
        ,[SameAsDelivery] BIT
        ,[AddressType] VARCHAR(50)
        ,[AddressLine1] VARCHAR(50)
        ,[AddressLine2] VARCHAR(250)
        ,[Country] VARCHAR(50)
        ,[CountryCode] VARCHAR(10)
        ,[Suburb] VARCHAR(50)
        ,[Province] VARCHAR(50)
,[District] VARCHAR(50)
        ,[Municipality] VARCHAR(50)
        ,[City] VARCHAR(50)
        ,[WardCode] VARCHAR(14)
        ,[RequestStatus] VARCHAR(50)
        ,[DetailStatus]  VARCHAR(50)
        ,[PostalCode] VARCHAR(4)
        ,IsPOAAttached BIT
        ,AddressSource VARCHAR(250)
        
        
       ,IsDeskVerified BIT 
       --,IsPOAAttached BIT 
       ,IsThirdPartyVerified BIT
       ,IsSiteVisitVerified BIT     
        
        ,PassedValidationCount INT
        ,FailedValidationCount INT
        ,ActivePOAFileCount INT
        );

    INSERT INTO @TempAddressList([RequestAddressID] 
        ,[MasterAddressID] 
        ,[AddressTypeID] 
        ,[ProvinceID] 
        ,[DistrictID] 
        ,[WardID] 
        ,[EditUserID] 
        ,[IsPreferred] 
        ,[IsActive] 
        ,[SameAsPostal] 
        ,[SameAsPayment] 
        ,[SameAsPhysical] 
        ,[SameAsDelivery] 
        ,[AddressType] 
        ,[AddressLine1] 
        ,[AddressLine2] 
        ,[Country] 
        ,[CountryCode] 
        ,[Suburb] 
        ,[Province] 
		,[District] 
        ,[Municipality] 
        ,[City] 
        ,[WardCode] 
        ,[RequestStatus] 
        ,[DetailStatus] 
        ,[PostalCode]       
        ,AddressSource                
       ,IsDeskVerified 
	    ,IsPOAAttached 
       ,IsThirdPartyVerified 
       ,IsSiteVisitVerified   
        ,PassedValidationCount 
        ,FailedValidationCount 
        ,ActivePOAFileCount)
Exec [dbo].[GetSupplierAddressList]@SupplierIdentificationID,@MasterSupplierIdentificationID


select 
	   (select top 1 cast(mt.IsValidCertificate as bit) 
		from LinkMasterSupplierTax lmst
		inner join MasterTax mt on lmst.MasterTaxID=mt.MasterTaxID
		inner join MasterSupplierIdentification msii on msii.MasterSupplierIdentificationID = lmst.MasterSupplierID
		Where msii.SupplierNumber = s.SupplierNumber
		order by mt.LastValidationDate desc) as TaxStatus,
		(select top 1 mt.ValidationResponse
		from LinkMasterSupplierTax lmst
		inner join MasterTax mt on lmst.MasterTaxID=mt.MasterTaxID
		inner join MasterSupplierIdentification msii on msii.MasterSupplierIdentificationID = lmst.MasterSupplierID
		Where msii.SupplierNumber = s.SupplierNumber
		order by mt.LastValidationDate desc) as TaxValidationResponseMsg,
		(select top 1 mt.LastValidationDate
		from LinkMasterSupplierTax lmst
		inner join MasterTax mt on lmst.MasterTaxID=mt.MasterTaxID
		inner join MasterSupplierIdentification msii on msii.MasterSupplierIdentificationID = lmst.MasterSupplierID
		Where msii.SupplierNumber = s.SupplierNumber
		order by mt.LastValidationDate desc) as TaxLastValidationDate,
		(select top 1 Case when GovernmentEmployee = 'Yes' Then cast(1 as bit) ELSE cast(0 as bit) END
					from @TempSI) as IsGovEmp,
	    --dbo.IsGovEmployee(@SupplierNumber) as IsGovEmp,
		--GETDATE() as GovEmpLastValidationDate,
		ISNULL((select LastVerificationDate from @TempSI), CAST('1900-01-01' AS DATETIME)) as GovEmpLastValidationDate,
		(select top 1 Case when RestrictedSupplier = 'Yes' Then cast(1 as bit) ELSE cast(0 as bit) END
					from @TempSI) as IsSupplierRestricted,
		(CASE WHEN (SELECT count(*) FROM MasterOwnership MO 
						LEFT JOIN MDDirectorType DT ON dt.DirectorTypeID = mo.DirectorTypeID
						LEFT JOIN MDCountry MC ON MC.CountryID = mo.CountryID
						LEFT JOIN MDIDType MDT ON MDT.IDTypeID = MO.IDTypeID
						LEFT JOIN MDDirectorStatus MDS ON MDS.DirectorStatusID = MO.DirectorStatusID
						LEFT JOIN LinkMasterSupplierOwnership LMO ON MO.MasterOwnershipID = LMO.MasterOwnershipID 
						LEFT JOIN MasterSupplierIdentification MSI ON MSI.MasterSupplierIdentificationID = LMO.MasterSupplierID
					WHERE  MSI.[SupplierNumber]  =  s.SupplierNumber and MO.IDTypeID in (2,3)) = 0 THEN cast(0 as bit) ELSE cast(1 as bit) END )as IsAnyDirectorForeign,
	   (select top 1 mt.ValidationResponse
		from LinkMasterSupplierTax lmst
		inner join MasterTax mt on lmst.MasterTaxID=mt.MasterTaxID
		inner join MasterSupplierIdentification msii on msii.MasterSupplierIdentificationID = lmst.MasterSupplierID
		Where msii.SupplierNumber = s.SupplierNumber
		order by mt.LastValidationDate desc) as TaxValidationResponseMsg,
		(select top 1 msii.SupplierRegistrationSecurityNumber
		FRom MasterSupplierIdentification msii
		Where msii.SupplierNumber = s.SupplierNumber) as SupplierRegistrationSecurityNumber,
		--GETDATE() as SupplierLastValidationDate,
		(select RestrictionLastVerificationDate from @TempSI) as SupplierLastValidationDate,
		d.LegalName,
		[dbo].[CheckDirectPossibleDirectorCollusion](@SupplierNumber, @RFQID) as PossibleCollusion,
		(	SELECT top 1 MBD.[MasterBBBEEDetailsID]   
	        FROM
				LinkMasterSupplierBBBEEDetails LMSBD WITH(NOLOCK)
				INNER JOIN MasterBBBEEDetails MBD WITH(NOLOCK) ON LMSBD.MasterBBBEEDetailsID = MBD.MasterBBBEEDetailsID
				LEFT JOIN MDBBBEEVerificationRegulator VR WITH(NOLOCK) ON VR.BBBEEVerificationRegulatorID = MBD.BBBEEVerificationRegulatorID
				LEFT JOIN MDBBBEEStatusLevelOfContributor SLC WITH(NOLOCK) ON SLC.BBBEEStatusLevelOfContributorID = MBD.BBBEEStatusLevelOfContributorID
				LEFT JOIN MDBBBEEIRBARegisteredAuditors IRBA WITH(NOLOCK) ON IRBA.IRBARegisteredAuditorID = MBD.IRBARegisteredAuditorID
				LEFT JOIN MDBBBEESANASVerificationAgencies SANAS WITH(NOLOCK) ON SANAS.SanasVerificationAgencyID = MBD.SANASAccreditedAgencyID
				LEFT JOIN MDBBBEESectorCharter SC WITH(NOLOCK) ON SC.SectorCharterID = MBD.SectorCharterID
				LEFT JOIN MDBBBEESectorCharter SSC WITH(NOLOCK) ON SSC.SectorCharterID = MBD.SubSectorCharterID
				LEFT JOIN MDBBBEECertificateType CT WITH(NOLOCK) ON CT.CertificateTypeID = MBD.CertificateTypeID
				LEFT JOIN MDBBBEEValidationStatus VS WITH(NOLOCK) ON MBD.ValidationStatusID = VS.MDBBBEEValidationStatusID
			WHERE
				(LMSBD.MasterSupplierIdentificationID = d.MasterSupplierIdentificationID)
			AND MBD.CertificateTypeID <> 4 	) as MasterBBBEEDetailsID,
		   (SELECT top 1  MBD.[LastValidationDate]   
	        FROM
				LinkMasterSupplierBBBEEDetails LMSBD WITH(NOLOCK)
				INNER JOIN MasterBBBEEDetails MBD WITH(NOLOCK) ON LMSBD.MasterBBBEEDetailsID = MBD.MasterBBBEEDetailsID
				LEFT JOIN MDBBBEEVerificationRegulator VR WITH(NOLOCK) ON VR.BBBEEVerificationRegulatorID = MBD.BBBEEVerificationRegulatorID
				LEFT JOIN MDBBBEEStatusLevelOfContributor SLC WITH(NOLOCK) ON SLC.BBBEEStatusLevelOfContributorID = MBD.BBBEEStatusLevelOfContributorID
				LEFT JOIN MDBBBEEIRBARegisteredAuditors IRBA WITH(NOLOCK) ON IRBA.IRBARegisteredAuditorID = MBD.IRBARegisteredAuditorID
				LEFT JOIN MDBBBEESANASVerificationAgencies SANAS WITH(NOLOCK) ON SANAS.SanasVerificationAgencyID = MBD.SANASAccreditedAgencyID
				LEFT JOIN MDBBBEESectorCharter SC WITH(NOLOCK) ON SC.SectorCharterID = MBD.SectorCharterID
				LEFT JOIN MDBBBEESectorCharter SSC WITH(NOLOCK) ON SSC.SectorCharterID = MBD.SubSectorCharterID
				LEFT JOIN MDBBBEECertificateType CT WITH(NOLOCK) ON CT.CertificateTypeID = MBD.CertificateTypeID
				LEFT JOIN MDBBBEEValidationStatus VS WITH(NOLOCK) ON MBD.ValidationStatusID = VS.MDBBBEEValidationStatusID
			WHERE
				(LMSBD.MasterSupplierIdentificationID = d.MasterSupplierIdentificationID)
			AND MBD.CertificateTypeID <> 4 	) as BBBEELastValidationDate,
		   (SELECT top 1  CT.CertificateTypeID  
	        FROM
				LinkMasterSupplierBBBEEDetails LMSBD WITH(NOLOCK)
				INNER JOIN MasterBBBEEDetails MBD WITH(NOLOCK) ON LMSBD.MasterBBBEEDetailsID = MBD.MasterBBBEEDetailsID
				LEFT JOIN MDBBBEEVerificationRegulator VR WITH(NOLOCK) ON VR.BBBEEVerificationRegulatorID = MBD.BBBEEVerificationRegulatorID
				LEFT JOIN MDBBBEEStatusLevelOfContributor SLC WITH(NOLOCK) ON SLC.BBBEEStatusLevelOfContributorID = MBD.BBBEEStatusLevelOfContributorID
				LEFT JOIN MDBBBEEIRBARegisteredAuditors IRBA WITH(NOLOCK) ON IRBA.IRBARegisteredAuditorID = MBD.IRBARegisteredAuditorID
				LEFT JOIN MDBBBEESANASVerificationAgencies SANAS WITH(NOLOCK) ON SANAS.SanasVerificationAgencyID = MBD.SANASAccreditedAgencyID
				LEFT JOIN MDBBBEESectorCharter SC WITH(NOLOCK) ON SC.SectorCharterID = MBD.SectorCharterID
				LEFT JOIN MDBBBEESectorCharter SSC WITH(NOLOCK) ON SSC.SectorCharterID = MBD.SubSectorCharterID
				LEFT JOIN MDBBBEECertificateType CT WITH(NOLOCK) ON CT.CertificateTypeID = MBD.CertificateTypeID
				LEFT JOIN MDBBBEEValidationStatus VS WITH(NOLOCK) ON MBD.ValidationStatusID = VS.MDBBBEEValidationStatusID
			WHERE
				(LMSBD.MasterSupplierIdentificationID = d.MasterSupplierIdentificationID)
			AND MBD.CertificateTypeID <> 4 	) as CertificateTypeID,
		(	SELECT top 1 MBD.[BBBEEStatusID]   
	        FROM
				LinkMasterSupplierBBBEEDetails LMSBD WITH(NOLOCK)
				INNER JOIN MasterBBBEEDetails MBD WITH(NOLOCK) ON LMSBD.MasterBBBEEDetailsID = MBD.MasterBBBEEDetailsID
				LEFT JOIN MDBBBEEVerificationRegulator VR WITH(NOLOCK) ON VR.BBBEEVerificationRegulatorID = MBD.BBBEEVerificationRegulatorID
				LEFT JOIN MDBBBEEStatusLevelOfContributor SLC WITH(NOLOCK) ON SLC.BBBEEStatusLevelOfContributorID = MBD.BBBEEStatusLevelOfContributorID
				LEFT JOIN MDBBBEEIRBARegisteredAuditors IRBA WITH(NOLOCK) ON IRBA.IRBARegisteredAuditorID = MBD.IRBARegisteredAuditorID
				LEFT JOIN MDBBBEESANASVerificationAgencies SANAS WITH(NOLOCK) ON SANAS.SanasVerificationAgencyID = MBD.SANASAccreditedAgencyID
				LEFT JOIN MDBBBEESectorCharter SC WITH(NOLOCK) ON SC.SectorCharterID = MBD.SectorCharterID
				LEFT JOIN MDBBBEESectorCharter SSC WITH(NOLOCK) ON SSC.SectorCharterID = MBD.SubSectorCharterID
				LEFT JOIN MDBBBEECertificateType CT WITH(NOLOCK) ON CT.CertificateTypeID = MBD.CertificateTypeID
				LEFT JOIN MDBBBEEValidationStatus VS WITH(NOLOCK) ON MBD.ValidationStatusID = VS.MDBBBEEValidationStatusID
			WHERE
				(LMSBD.MasterSupplierIdentificationID = d.MasterSupplierIdentificationID)
			AND MBD.CertificateTypeID <> 4 	) as BBBEEStatusID,
		(	SELECT MBD.[BBBEEStatusLevelOfContributorID]   
	        FROM
				LinkMasterSupplierBBBEEDetails LMSBD WITH(NOLOCK)
				INNER JOIN MasterBBBEEDetails MBD WITH(NOLOCK) ON LMSBD.MasterBBBEEDetailsID = MBD.MasterBBBEEDetailsID
				LEFT JOIN MDBBBEEVerificationRegulator VR WITH(NOLOCK) ON VR.BBBEEVerificationRegulatorID = MBD.BBBEEVerificationRegulatorID
				LEFT JOIN MDBBBEEStatusLevelOfContributor SLC WITH(NOLOCK) ON SLC.BBBEEStatusLevelOfContributorID = MBD.BBBEEStatusLevelOfContributorID
				LEFT JOIN MDBBBEEIRBARegisteredAuditors IRBA WITH(NOLOCK) ON IRBA.IRBARegisteredAuditorID = MBD.IRBARegisteredAuditorID
				LEFT JOIN MDBBBEESANASVerificationAgencies SANAS WITH(NOLOCK) ON SANAS.SanasVerificationAgencyID = MBD.SANASAccreditedAgencyID
				LEFT JOIN MDBBBEESectorCharter SC WITH(NOLOCK) ON SC.SectorCharterID = MBD.SectorCharterID
				LEFT JOIN MDBBBEESectorCharter SSC WITH(NOLOCK) ON SSC.SectorCharterID = MBD.SubSectorCharterID
				LEFT JOIN MDBBBEECertificateType CT WITH(NOLOCK) ON CT.CertificateTypeID = MBD.CertificateTypeID
				LEFT JOIN MDBBBEEValidationStatus VS WITH(NOLOCK) ON MBD.ValidationStatusID = VS.MDBBBEEValidationStatusID
			WHERE
				(LMSBD.MasterSupplierIdentificationID = d.MasterSupplierIdentificationID)
			AND MBD.CertificateTypeID <> 4 	) as BBBEEStatusLevelOfContributorID,
			(select top 1 OOsRFQCode from RFQ where CSDRFQCode = @RFQCODE) as OOsRFQCode,
			(select top 1 Title from RFQ where CSDRFQCode = @RFQCODE) as Title,
		    (select top 1 Case when RestrictedDirector = 'Yes' Then cast(1 as bit) ELSE cast(0 as bit) END
					from @TempSI) as IsAnyDirectorRestricted,
			(select top 1 r.IndirectPossibleCollusionChecked from RFQ r where CSDRFQCode = @RFQCODE order by r.RFQID desc) as IndirectPossibleCollusionChecked,
			(select top 1 r.IndirectPossibleCollusionLastCheckedDate from RFQ r where CSDRFQCode = @RFQCODE order by r.RFQID desc) as IndirectPossibleCollusionLastCheckedDate,
		   (CASE WHEN (SELECT count(*)  FROM IndirectPossibleCollusion ind
									    INNER JOIN RFQ r on ind.RFQId = r.RFQID
					WHERE r.CSDRFQCode = @RFQCODE) = 0 THEN cast(0 as bit) ELSE cast(1 as bit) END) as ThereIsIndirectPossibleCollusion,

			-- BankVerificationDate
			--GETDATE() AS BankLastValidationDate,
			ISNULL((select top 1 mba.BankVerificationDate 
			from MasterSupplierIdentification msi
			left join LinkMasterBankAccount lmb
			 on msi.MasterSupplierIdentificationID = lmb.MasterSupplierIdentificationID
			left join MasterBankAccount mba
			 on mba.MasterBankAccountID = lmb.MasterBankAccountID
			where mba.IsPreferredAccount = 1 and msi.SupplierNumber = @SupplierNumber), CAST('1900-01-01' AS DATETIME)) AS BankLastValidationDate,
			
			-- OwnershipLastValidationDate
			ISNULL((SELECT top 1 mo.LastValidationDate 
				FROM MasterOwnership MO 
					LEFT JOIN MDDirectorType DT ON dt.DirectorTypeID = mo.DirectorTypeID
					LEFT JOIN MDCountry MC ON MC.CountryID = mo.CountryID
					LEFT JOIN MDIDType MDT ON MDT.IDTypeID = MO.IDTypeID
					LEFT JOIN MDDirectorStatus MDS ON MDS.DirectorStatusID = MO.DirectorStatusID
					LEFT JOIN LinkMasterSupplierOwnership LMO ON MO.MasterOwnershipID = LMO.MasterOwnershipID 
					LEFT JOIN MasterSupplierIdentification MSI ON MSI.MasterSupplierIdentificationID = LMO.MasterSupplierID
				WHERE  MSI.[SupplierNumber]  = @SupplierNumber order by mo.LastValidationDate desc), CAST('1900-01-01' AS DATETIME)) AS OwnershipLastValidationDate,
			--GETDATE() AS OwnershipLastValidationDate,

			-- AddressLastValidationDate [GET THE PoA Validation Date]
			GETDATE() AS AddressLastValidationDate,

			-- Bring back the Statuses for Business rules on 
			ISNULL((SELECT top 1 BankVerificationStatusID FROM [dbo].[MasterSupplierIdentification] msi WITH(NOLOCK)
			INNER JOIN [dbo].[LinkMasterBankAccount] lmb WITH(NOLOCK) ON lmb.[MasterSupplierIdentificationID] = msi.[MasterSupplierIdentificationID]
			INNER JOIN [dbo].[MasterBankAccount] C WITH(NOLOCK) ON C.[MasterBankAccountID] = lmb.[MasterBankAccountID] AND C.[IsPreferredAccount] = 1
			WHERE msi.[SupplierNumber] = @SupplierNumber), 0) AS BankVerificationStatus,

			-- POA
			--select top 1 ma.MasterAddressID
			--from MasterAddress ma 
			--INNER JOIN MasterAddressPOAFile mpoa on mpoa.MasterAddressID = ma.MasterAddressID and mpoa.Deleted = 0
			--INNER JOIN LinkMasterSupplierAddress lsa on lsa.MasterAddressID = ma.MasterAddressID
			--INNER JOIN MasterSupplierIdentification msi on msi.MasterSupplierIdentificationID = lsa.MasterSupplierID
			--Where msi.SupplierNumber = @SupplierNumber  AND ma.IsActive = 1 AND ma.IsPreferred = 1
			--order by ma.EditDate desc

			--1 AS POAVerificationStatus,  -- LinkMasterAddress is Empty on both Dev and Test
			--ISNULL(((select top 1 mpoa.MDValidationStatusID
			--from MasterAddress ma 
			--INNER JOIN MasterAddressPOAFile mpoa on mpoa.MasterAddressID = ma.MasterAddressID and mpoa.Deleted = 0
			--INNER JOIN LinkMasterSupplierAddress lsa on lsa.MasterAddressID = ma.MasterAddressID
			--INNER JOIN MasterSupplierIdentification msi on msi.MasterSupplierIdentificationID = lsa.MasterSupplierID
			--Where msi.SupplierNumber = @SupplierNumber  AND ma.IsActive = 1 AND ma.IsPreferred = 1
			--order by ma.EditDate desc)), 0) AS POAVerificationStatus,
			(select count(*) from @TempAddresslist
			where AddressTypeID = 1 and  IsActive = 1 and ActivePOAFileCount > 0 and IsPOAAttached >0) AS POAVerificationStatus,

			ISNULL((SELECT sum(OwnershipPercentage)  
					FROM MasterOwnership MO 
						LEFT JOIN MDDirectorType DT ON dt.DirectorTypeID = mo.DirectorTypeID
						LEFT JOIN MDCountry MC ON MC.CountryID = mo.CountryID
						LEFT JOIN MDIDType MDT ON MDT.IDTypeID = MO.IDTypeID
						LEFT JOIN MDDirectorStatus MDS ON MDS.DirectorStatusID = MO.DirectorStatusID
						LEFT JOIN LinkMasterSupplierOwnership LMO ON MO.MasterOwnershipID = LMO.MasterOwnershipID 
						LEFT JOIN MasterSupplierIdentification MSI ON MSI.MasterSupplierIdentificationID = LMO.MasterSupplierID
					WHERE  MSI.[SupplierNumber]  = @SupplierNumber), 0) AS OwnershipPercentage,
           SupplierNumber = @SupplierNumber,
           SupplierRegistrationSecurityNumber = s.SupplierRegistrationSecurityNumber,

		   ISNULL((Select sum(SharesInterestPercentage)
				   FROM	MasterOwnershipNonNatural A
					INNER JOIN LinkMasterSupplierOwnershipNonNatural E
						ON E.MasterOwnershipNonNaturalID = A.MasterOwnershipNonNaturalID
						AND E.MasterSupplierIdentificationID = (Select MasterSupplierIdentificationID FROM	MasterSupplierIdentification msi WHERE  msi.[SupplierNumber]  = @SupplierNumber))
					   , 0) AS OwnershipNonNaturalPercentage
		   
		   
 from
	MasterSupplierIdentification s
	inner join MasterSupplierDetail d
	on s.MasterSupplierIdentificationID = d.MasterSupplierIdentificationID
	WHERE s.SupplierNumber = @SupplierNumber

END
GO

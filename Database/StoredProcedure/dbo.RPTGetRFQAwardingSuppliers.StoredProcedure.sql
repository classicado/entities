USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTGetRFQAwardingSuppliers]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE     PROCEDURE [dbo].[RPTGetRFQAwardingSuppliers] 
(
    @CSDRFQCode varchar(500),
	@SupplierNumbers varchar(50),
	@SearchString varchar(500) = ''
)
AS
BEGIN
	SET NOCOUNT ON;

    -- Declare a table variable to store the result set

	 DECLARE @SupplierTable TABLE (SupplierNumber NVARCHAR(50));

	  INSERT INTO @SupplierTable (SupplierNumber)
    SELECT Value
    FROM dbo.SPLIT_DELIMITED_STRING(@SupplierNumbers, ',');

DECLARE @RFQAwardingSuppliers TABLE
(
    RowNum INT,
    [OOsRFQCode] varchar(500),
    [ValidityDate] datetime NULL,
    [ClosingDate] datetime NULL,
    [AwardDate] datetime NULL,
    [MDRFQCancellationReasonID] int NULL,
    [OOSName] varchar(500),
    [Email] varchar(500),
    [Title] varchar(500),
    [SendNotification] bit NULL,
    [RFQAwarded] bit NULL,
    [SupplierNumber] varchar(20) NULL,
    [ResponseReceived] bit NULL,
    [Description] varchar(500) NULL,
    [TradingName] varchar(500) NULL,
    [AwardedTo] bit NULL,
    [Name] varchar(500) NULL,
    [Surname] varchar(500) NULL,
    [BusinessStatus] varchar(500) NULL,
	[CSDActiveStatus] bit,
    [CellphoneNumber] varchar(50) NULL,
    [EmailAddress] varchar(500) NULL,
    [DateEmailSentOnAwarded] datetime null,
    [DateEmailSentOnNotAwarded] datetime null,
    [PriceQuoted] decimal(18,2) null,
    TaxStatus bit null,
    IsGovEmp bit null,
    IsSupplierRestricted bit null,
    IsAnyDirectorRestricted bit null,
    TaxValidationResponseMsg varchar(max) null,
    SupplierRegistrationSecurityNumber varchar(200),
    MDRFQItemDetailQuotationStatusID int null,
    PossibleCollusion int null,
    MasterBBBEEDetailsID int null,
    BBBEEStatusID int null,
	BBBEEStatusName varchar(50),
    BBBEEStatusLevelOfContributorID int null,
    InvitedSuppliersCount int null, -- Invited suppliers
    QuotationReceivedCount int null,
    QuotationReceivedPercentage decimal(18,1) null,
    SACompanyNumber varchar(200) NULL,
    IdentificationType varchar(200) NULL,
    ForeignCompanyRegistrationNumber varchar(200) NULL,
    SATrustRegistrationNumber varchar(200) NULL,
    ForeignTrustRegistrationNumber varchar(200) NULL,
    ForeignIDNumber varchar(200) NULL, 
    ForeignPassportNumber varchar(200) NULL,
    ISINNumber varchar(200) NULL,
    InternalIdentificationNumber varchar(200) NULL,
    NonProfitOrganisationNumber varchar(200) NULL, 
    OrganOfStateIDNumber varchar(200) NULL,
    SAIdentificationNumber varchar(200) NULL,
    WorkPermitNumber varchar(200) NULL,
    TaxLastValidationDate varchar(200),
    GovEmpLastValidationDate varchar(200),
    SupplierLastValidationDate varchar(200),
    BBBEELastValidationDate varchar(200),
    DirectorLastValidationDate varchar(200),
    BidOfficeContactPerson varchar(200),
    PreferredBidOfficeContactEmail varchar(200),
    PreferredBidOfficeContactNumber varchar(200),
    AddressProvince varchar(200), 
    Addressline1 varchar(200),
    TotalAnnualTurnover INT,
    BBBEE_BlackOwnership decimal,  
    BBBEE_BlackWomanOwnership decimal,  
    BBBEE_BlackYouth decimal,  
    BBBEE_BlackDisabled decimal,  
    BBBEE_BlackUnemployed decimal,  
    BBBEE_BlackMilitaryVeterans decimal,  
    BBBEE_BlackLivingInRuralAreas decimal,  
    BBBEE_BlackLivingInTownships decimal,  
    BBBEE_Status NVARCHAR(50),  
    BasedOnOwnership_BlackOwnership decimal,  
    BasedOnOwnership_BlackWomanOwnership decimal,  
    BasedOnOwnership_BlackYouthOwnership decimal,  
    BasedOnOwnership_BlackMilitaryVeterans decimal,  
    BasedOnOwnership_BlackPeopleWithDisability decimal,  
    BasedOnOwnership_ForeignOwnershipPer decimal,  
    BasedOnOwnership_OwnedByPeople decimal,  
    BasedOnOwnership_OwnedByWoman decimal,  
    BasedOnOwnership_OwnedByYouth decimal,  
    BasedOnOwnership_OwnedByDisabled decimal,  
    BasedOnOwnership_MilitaryVeterans decimal,  
    BasedOnOwnership_BlackRuralOrTownship decimal,  
    BasedOnOwnership_RuralOrTownship decimal,
	IndirectCollusionDirectors varchar(4),
    OwnershipBasedOn varchar(200) 
);


INSERT INTO @RFQAwardingSuppliers
select
	  ROW_NUMBER() OVER (ORDER BY r.OOsRFQCode) AS RowNum,
      r.OOsRFQCode,
	  r.ValidityDate,
	  r.ClosingDate,
	  r.AwardDate,
	  r.MDRFQCancellationReasonID,
	  GT.Name as 'OOSName',
	  r.EnquiryEmail as 'Email',
	  r.Title,
	  r.SendNotification,
	  CASE 
      WHEN s.EventCode = 'Status_NotAwarded'
           THEN CAST(0 as bit)
	  WHEN s.EventCode  = 'Status_Awarded'
		   THEN CAST(1 as bit)
      ELSE NULL END as 'RFQAwarded',
	  LS.SupplierNumber,
	  CASE 
      WHEN LS.ResponseReceived IS NULL
            THEN CAST(0 as bit) 
	  WHEN LS.ResponseReceived = 0
            THEN CAST(0 as bit) 
      ELSE CAST(1 as bit) END as 'ResponseReceived',
	  Ls.LegalName as Description, 
	  LS.TradingName,
	  CASE 
      WHEN LS.Awarded IS NULL
		THEN CAST(0 as bit)
	  WHEN LS.Awarded = 0
            THEN CAST(0 as bit)
      ELSE CAST(1 as bit) END as 'AwardedTo',
	  (select top 1 MC.Name 
	  FROM [MasterSupplierIdentification] MSI WITH(NOLOCK)
			INNER JOIN dbo.[LinkMasterSupplierContact] LMSC WITH(NOLOCK) ON LMSC.[MasterSupplierID] = MSI.[MasterSupplierIdentificationID]
			INNER JOIN dbo.[MasterContact] MC WITH(NOLOCK) ON MC.[MasterContactID] = LMSC.[MasterContactID]
			Where MSI.SupplierNumber = LS.SupplierNumber
			Order by MC.IsPreferred desc) as 'Name',
	  (select top 1 MC.Surname 
	  FROM [MasterSupplierIdentification] MSI WITH(NOLOCK)
			INNER JOIN dbo.[LinkMasterSupplierContact] LMSC WITH(NOLOCK) ON LMSC.[MasterSupplierID] = MSI.[MasterSupplierIdentificationID]
			INNER JOIN dbo.[MasterContact] MC WITH(NOLOCK) ON MC.[MasterContactID] = LMSC.[MasterContactID]
			INNER JOIN vSupplierDetail VSD on VSD.SupplierNumber = MSI.SupplierNumber
			Where MSI.SupplierNumber = LS.SupplierNumber
			Order by MC.IsPreferred desc) as 'Surname',

			 (select top 1 VSD.BusinessStatus
	  FROM [MasterSupplierIdentification] MSI WITH(NOLOCK)
			INNER JOIN dbo.[LinkMasterSupplierContact] LMSC WITH(NOLOCK) ON LMSC.[MasterSupplierID] = MSI.[MasterSupplierIdentificationID]
			INNER JOIN dbo.[MasterContact] MC WITH(NOLOCK) ON MC.[MasterContactID] = LMSC.[MasterContactID]
			INNER JOIN vSupplierDetail VSD on VSD.SupplierNumber = MSI.SupplierNumber
			Where VSD .SupplierNumber = LS.SupplierNumber
			) as 'BusinessStatus',
			 (select top 1 MSI.IsActive
	  FROM [MasterSupplierIdentification] MSI WITH(NOLOCK)
			INNER JOIN dbo.[LinkMasterSupplierContact] LMSC WITH(NOLOCK) ON LMSC.[MasterSupplierID] = MSI.[MasterSupplierIdentificationID]
			INNER JOIN dbo.[MasterContact] MC WITH(NOLOCK) ON MC.[MasterContactID] = LMSC.[MasterContactID]
			INNER JOIN vSupplierDetail VSD on VSD.SupplierNumber = MSI.SupplierNumber
			Where VSD .SupplierNumber = LS.SupplierNumber
			) as 'CSDActiveStatus',
	  
	  (select top 1 MC.CellphoneNumber 
	  FROM [MasterSupplierIdentification] MSI WITH(NOLOCK)
			INNER JOIN dbo.[LinkMasterSupplierContact] LMSC WITH(NOLOCK) ON LMSC.[MasterSupplierID] = MSI.[MasterSupplierIdentificationID]
			INNER JOIN dbo.[MasterContact] MC WITH(NOLOCK) ON MC.[MasterContactID] = LMSC.[MasterContactID]
			Where MSI.SupplierNumber = LS.SupplierNumber
			Order by MC.PreferCellphone desc) as 'CellphoneNumber',
	  (select top 1 MC.EmailAddress 
	  FROM [MasterSupplierIdentification] MSI WITH(NOLOCK)
			INNER JOIN dbo.[LinkMasterSupplierContact] LMSC WITH(NOLOCK) ON LMSC.[MasterSupplierID] = MSI.[MasterSupplierIdentificationID]
			INNER JOIN dbo.[MasterContact] MC WITH(NOLOCK) ON MC.[MasterContactID] = LMSC.[MasterContactID]
			Where MSI.SupplierNumber = LS.SupplierNumber
			Order by MC.PreferEmail desc) as 'EmailAddress',
	   LS.DateEmailSentOnAwarded,
	   LS.DateEmailSentOnNotAwarded,
	   (select ISNULL(Sum(a.ItemDetailUnitPrice * b.Quantity),0) from LinkRFQSupplierItemDetail a inner join LinkRFQItemDetail b on a.LinkRFQItemDetailId = b.LinkRFQItemDetailId where a.SupplierNumber = LS.SupplierNumber and a.RFQID = r.RFQID and b.CSDRFQCode = r.CSDRFQCode) as PriceQuoted,
	   (select top 1 cast(mt.IsValidCertificate as bit) 
		from LinkMasterSupplierTax lmst
		inner join MasterTax mt on lmst.MasterTaxID=mt.MasterTaxID
		inner join MasterSupplierIdentification msii on msii.MasterSupplierIdentificationID = lmst.MasterSupplierID
		Where msii.SupplierNumber = LS.SupplierNumber
		order by mt.LastValidationDate desc) as TaxStatus,
		cast((CASE WHEN (SELECT count(*)  FROM vSupplierDirectorFlag vGovEmp
								INNER JOIN [MasterOwnership] mo on mo.MasterOwnershipID = vGovEmp.MasterOwnershipID 
								AND NOT (vGovEmp.SupplierClassificationID = 4 AND vGovEmp.SupplierSubClassificationID = 15)
								AND vGovEmp.SupplierClassificationID NOT IN (6,5)
								WHERE SupplierNumber = LS.SupplierNumber) = 0 THEN 0 ELSE 1 END) as bit) as IsGovEmp,
	    --dbo.IsGovEmployee(LS.SupplierNumber) as IsGovEmp,
		dbo.IsRestrictedSupplier(LS.SupplierNumber) as IsSupplierRestricted,
		dbo.IsTheAnyDirectorRestricted(LS.SupplierNumber) as IsAnyDirectorRestricted,
	   (select top 1 mt.ValidationResponse
		from LinkMasterSupplierTax lmst
		inner join MasterTax mt on lmst.MasterTaxID=mt.MasterTaxID
		inner join MasterSupplierIdentification msii on msii.MasterSupplierIdentificationID = lmst.MasterSupplierID
		Where msii.SupplierNumber = LS.SupplierNumber
		order by mt.LastValidationDate desc) as TaxValidationResponseMsg,
		(select top 1 msii.SupplierRegistrationSecurityNumber
		FRom MasterSupplierIdentification msii
		Where msii.SupplierNumber = LS.SupplierNumber) as SupplierRegistrationSecurityNumber,
		r.MDRFQItemDetailQuotationStatusID,
		dbo.CheckDirectPossibleDirectorCollusion(LS.SupplierNumber, r.RFQID) as PossibleCollusion,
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
				(LMSBD.MasterSupplierIdentificationID =  (select top 1 MasterSupplierIdentificationID from MasterSupplierIdentification msi where msi.SupplierNumber = LS.SupplierNumber))
			AND MBD.CertificateTypeID <> 4 ) as MasterBBBEEDetailsID,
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
				(LMSBD.MasterSupplierIdentificationID = (select top 1 MasterSupplierIdentificationID from MasterSupplierIdentification msi where msi.SupplierNumber = LS.SupplierNumber))
			AND MBD.CertificateTypeID <> 4 	) as BBBEEStatusID,
			(	SELECT top 1 BBBSTATUS.Name  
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
				LEFT JOIN [MDBBBEEStatus] BBBSTATUS WITH(NOLOCK) ON BBBSTATUS.BBBEEStatusID = MBD.[BBBEEStatusID]  
			WHERE
				(LMSBD.MasterSupplierIdentificationID = (select top 1 MasterSupplierIdentificationID from MasterSupplierIdentification msi where msi.SupplierNumber = LS.SupplierNumber))
			AND MBD.CertificateTypeID <> 4 	) as BBBEEStatusName,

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
				(LMSBD.MasterSupplierIdentificationID = (select top 1 MasterSupplierIdentificationID from MasterSupplierIdentification msi where msi.SupplierNumber = LS.SupplierNumber))
			AND MBD.CertificateTypeID <> 4 	) as BBBEEStatusLevelOfContributorID,

			(SELECT COUNT(*) FROM LinkSupplierRFQ f WHERE f.RFQID = RFQID) AS 'InvitedSuppliersCount', -- invited suppliers
			(SELECT COUNT(*) FROM RFQQuotationFile q WHERE q.RFQID = RFQID) AS 'QuotationReceivedCount', -- quotations received
			((SELECT COUNT(*) FROM RFQQuotationFile q WHERE q.RFQID = RFQID)/100) AS 'QuotationReceivedPercentage', -- quotations received %
			
			--select * from MDIDType;

			-- Subquery for SACompanyNumber
			(MSD.SACompanyNumber) as SACompanyNumber,

			-- Subquery for IdentificationType  
				(Select top 1 MDT.Name
					FROM MDIDType MDT
						where mdt.IDTypeID = msd.IDTypeID )  AS IdentificationType ,

			--ForeignCompanyRegistrationNumber
			(MSD.ForeignCompanyRegistrationNumber) as ForeignCompanyRegistrationNumber,

				-- SATrustCompanyRegistrationNumber
			(MSD.SATrustRegistrationNumber) as SATrustRegistrationNumber,

				-- ForeignTrustCompanyRegistrationNumber
			(MSD.ForeignTrustRegistrationNumber) as ForeignTrustRegistrationNumber,

			-- ForeignIdentificationNumber
			(MSD.ForeignIDNumber) as ForeignIDNumber,

			-- ForeignPassportNumber
			(MSD.ForeignPassportNumber) as ForeignPassportNumber,

				-- InternationalSecuritiesIdentificationNumber
			(MSD.InternationalSecuritiesIdentificationNumber) as ISINNumber,

				
					-- InternalIdentificationNumber ---- UNKOWN FOR NOW
			(MSD.InternationalSecuritiesIdentificationNumber) as InternalIdentificationNumber,

				
					-- NonProfitOrganisationNumber
			(MSD.NonProfitOrganisationNumber) as NonProfitOrganisationNumber,

				-- OrganOfStateIDNumber
			(MSD.OoSIDNumber) as OrganOfStateIDNumber,

				-- SAIdentificationNumber
			(MSD.SAIDNumber) as SAIdentificationNumber,

				-- WorkPermitNumber
				(MSD.WorkPermitNumber) as WorkPermitNumber ,

				--MSI. as CSDStatus,
				--- Begining of getting Compliance Date ---

				---- TaxLastValidationDate
				 (select top 1 mt.LastValidationDate 
				from LinkMasterSupplierTax lmst
				inner join MasterTax mt on lmst.MasterTaxID=mt.MasterTaxID
				inner join MasterSupplierIdentification msii on msii.MasterSupplierIdentificationID = lmst.MasterSupplierID
				Where msii.SupplierNumber = LS.SupplierNumber
				order by mt.LastValidationDate desc) AS TaxLastValidationDate,

				---- GovEmpLastValidationDate
				GETDATE() AS GovEmpLastValidationDate,

					---- Subquery for BBBEELastValidationDate
				GETDATE() AS SupplierLastValidationDate,
					(	SELECT top 1 MBD.LastValidationDate 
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
				(LMSBD.MasterSupplierIdentificationID =  (select top 1 MasterSupplierIdentificationID from MasterSupplierIdentification msi where msi.SupplierNumber = LS.SupplierNumber))
			AND MBD.CertificateTypeID <> 4 ) AS BBBEELastValidationDate ,

			GETDATE() AS DirectorLastValidationDate ,

				---- Subquery for BidOfficeContactPerson
			(select top 1 MC.Name+' '+MC.Surname

	  FROM [MasterSupplierIdentification] MSI WITH(NOLOCK)
			INNER JOIN dbo.[LinkMasterSupplierContact] LMSC WITH(NOLOCK) ON LMSC.[MasterSupplierID] = MSI.[MasterSupplierIdentificationID]
			INNER JOIN dbo.[MasterContact] MC WITH(NOLOCK) ON MC.[MasterContactID] = LMSC.[MasterContactID]
			Where MSI.SupplierNumber = LS.SupplierNumber
			Order by MC.IsPreferred desc) as BidOfficeContactPerson,

			-- Subquery for PreferredBidOfficeContactEmail
			(select top 1 MC.EmailAddress 
	  FROM [MasterSupplierIdentification] MSI WITH(NOLOCK)
			INNER JOIN dbo.[LinkMasterSupplierContact] LMSC WITH(NOLOCK) ON LMSC.[MasterSupplierID] = MSI.[MasterSupplierIdentificationID]
			INNER JOIN dbo.[MasterContact] MC WITH(NOLOCK) ON MC.[MasterContactID] = LMSC.[MasterContactID]
			Where MSI.SupplierNumber = LS.SupplierNumber
			Order by MC.IsPreferred desc) as PreferredBidOfficeContactEmail,

			-- Subquery for PreferredBidOfficeContactNumber
			(select top 1 MC.CellphoneNumber 
	  FROM [MasterSupplierIdentification] MSI WITH(NOLOCK)
			INNER JOIN dbo.[LinkMasterSupplierContact] LMSC WITH(NOLOCK) ON LMSC.[MasterSupplierID] = MSI.[MasterSupplierIdentificationID]
			INNER JOIN dbo.[MasterContact] MC WITH(NOLOCK) ON MC.[MasterContactID] = LMSC.[MasterContactID]
			Where MSI.SupplierNumber = LS.SupplierNumber
			Order by MC.IsPreferred desc) as PreferredBidOfficeContactNumber,

			-- Subquery for AddressProvince
			(select top 1 MDP.Name
	  FROM [MasterSupplierIdentification] MSI WITH(NOLOCK)
			INNER JOIN dbo.[LinkMasterSupplierAddress] LMSC WITH(NOLOCK) ON LMSC.[MasterSupplierID] = MSI.[MasterSupplierIdentificationID]
			INNER JOIN dbo.[MasterAddress] MC WITH(NOLOCK) ON MC.MasterAddressID = LMSC.MasterAddressID
			inner Join dbo.MDProvince MDP on MC.ProvinceID = MDP.ProvinceID
			Where MSI.SupplierNumber = LS.SupplierNumber) as AddressProvince,

			-- Subquery for Addressline1
					(
  select top 1 MC.AddressLine1
	  FROM [MasterSupplierIdentification] MSI WITH(NOLOCK)
			INNER JOIN dbo.[LinkMasterSupplierAddress] LMSC WITH(NOLOCK) ON LMSC.[MasterSupplierID] = MSI.[MasterSupplierIdentificationID]
			INNER JOIN dbo.[MasterAddress] MC WITH(NOLOCK) ON MC.MasterAddressID = LMSC.MasterAddressID
			Where MSI.SupplierNumber = LS.SupplierNumber) as Addressline1,

					MSD.TotalAnnualTurnoverID as TotalAnnualTurnover,
 
		v.BBBEE_BlackOwnership,  
		v.BBBEE_BlackWomanOwnership,  
		v.BBBEE_BlackYouth,  
		v.BBBEE_BlackDisabled,  
		v.BBBEE_BlackUnemployed,  
		v.BBBEE_BlackMilitaryVeterans,  
		v.BBBEE_BlackLivingInRuralAreas,  
		v.BBBEE_BlackLivingInTownships,  
		v.BBBEE_Status,  
		v.BasedOnOwnership_BlackOwnership,  
		v.BasedOnOwnership_BlackWomanOwnership,  
		v.BasedOnOwnership_BlackYouthOwnership,  
		v.BasedOnOwnership_BlackMilitaryVeterans,  
		v.BasedOnOwnership_BlackPeopleWithDisability,  
		v.BasedOnOwnership_ForeignOwnershipPer,  
		v.BasedOnOwnership_OwnedByPeople,  
		v.BasedOnOwnership_OwnedByWoman,  
		v.BasedOnOwnership_OwnedByYouth,  
		v.BasedOnOwnership_OwnedByDisabled,  
		v.BasedOnOwnership_MilitaryVeterans,  
		v.BasedOnOwnership_BlackRuralOrTownship,  
		v.BasedOnOwnership_RuralOrTownship ,
		CASE WHEN EXISTS ( SELECT 1 FROM IndirectPossibleCollusion WHERE RFQID = r.RFQID) THEN 'Yes' ELSE 'No' END AS IndirectCollusionDirectors
		,v.OwernshipBasedOn
		
 FROM 
	[RFQ] r
	inner join LinkSupplierRFQ LS on r.RFQID = LS.RFQID
	inner join vRPTGetProcurementGoalsData v on LS.SupplierNumber = v.SupplierNumber 
	inner join MasterSupplierDetail MSD on MSD.MasterSupplierIdentificationID = LS.MasterSupplierIdentificationID
	inner join MDRFQStatus S on r.MDRFQStatusID = S.MDRFQStatusID
	inner join MDGovernmentType GT on GT.GovernmentTypeID = r.OOSPublisherID
	--left join LinkRFQSupplierItemDetail sit on LS.SupplierNumber = sit.SupplierNumber
	--INNER JOIN SupplierSearchRFQQueryParameters SS on r.RFQID = SS.RFQID
	WHERE r.CSDRFQCode = @CSDRFQCode
	AND( LOWER(LS.SupplierNumber) Like '%' + LOWER(@SearchString) + '%' OR @SearchString = ''
	OR LOWER(LS.LegalName) Like '%' + LOWER(@SearchString) + '%' OR @SearchString = '')
	AND (LS.UnInvited = 0 or LS.UnInvited IS NULL)
	AND LS.MDRFQItemDetailQuotationStatusID = 2 AND LS.SupplierNumber IN ( (SELECT SupplierNumber FROM @SupplierTable))

    SELECT
    *
FROM @RFQAwardingSuppliers
    ORDER BY 
        [SupplierNumber] ASC;
  
END
GO

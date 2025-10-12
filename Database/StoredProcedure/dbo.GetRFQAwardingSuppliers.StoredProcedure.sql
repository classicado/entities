USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetRFQAwardingSuppliers]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE           PROCEDURE [dbo].[GetRFQAwardingSuppliers]--'20acdbd2-c8ea-46f9-8994-a3ecd4e0b6fb',''
(
    @CSDRFQCode uniqueidentifier,
	@SearchString varchar(500) = ''
)
AS
BEGIN
	SET NOCOUNT ON;

	--Declare @IndirectPossibleCol Table(
	--SupplierNumber varchar(500),
	--RFQId int)

	--INSERT INTO @IndirectPossibleCol
	--Exec CheckRFQIndirectPossibleDirectorCollusion '@CSDRFQCode',''


	Declare @RFQAwardingSuppliers TABLE
	([OOsRFQCode] varchar(500),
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
	IndirectPossibleDirectorCollusion int null,
	MasterBBBEEDetailsID int null,
	BBBEEStatusID int null,
	BBBEEStatusLevelOfContributorID int null,

	InvitedSuppliersCount int null, -- Invited suppliers
	QuotationsReceivedCount int null,
	QuotationsReceivedPercentage decimal(18,1)  null
	)

INSERT INTO @RFQAwardingSuppliers
select 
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
			Where MSI.SupplierNumber = LS.SupplierNumber
			Order by MC.IsPreferred desc) as 'Surname',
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
		(Select count(*) from IndirectPossibleCollusion IPC where IPC.RFQId =  r.RFQID AND LS.SupplierNumber = IPC.SupplierNumber) as IndirectPossibleDirectorCollusion,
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

			(SELECT COUNT(*) FROM LinkSupplierRFQ f WHERE f.RFQID = r.RFQID) AS 'InvitedSuppliersCount', -- invited suppliers
			--(SELECT COUNT(*) FROM RFQQuotationFile q WHERE q.RFQID = r.RFQID) AS 'QuotationsReceivedCount', -- quotations received
			--(SELECT COUNT(*) FROM RFQQuotationFile q WHERE q.RFQID = r.RFQID)  * 100 /(SELECT COUNT(*) FROM LinkSupplierRFQ f WHERE f.RFQID = r.RFQID) AS 'QuotationsReceivedPercentage' -- quotations received %

			(SELECT COUNT(DISTINCT(SupplierNumber))FROM RFQQuotationFile q WHERE q.RFQID = r.RFQID) AS 'QuotationsReceivedCount', -- quotations received
			(SELECT COUNT(DISTINCT(SupplierNumber))FROM RFQQuotationFile q WHERE q.RFQID = r.RFQID)  * 100 /(SELECT COUNT(*) FROM LinkSupplierRFQ f WHERE f.RFQID = r.RFQID)
 FROM 
	[RFQ] r
	inner join LinkSupplierRFQ LS on r.RFQID = LS.RFQID
	inner join MDRFQStatus S on r.MDRFQStatusID = S.MDRFQStatusID
	inner join MDGovernmentType GT on GT.GovernmentTypeID = r.OOSPublisherID

	--left join LinkRFQSupplierItemDetail sit on LS.SupplierNumber = sit.SupplierNumber
	--INNER JOIN SupplierSearchRFQQueryParameters SS on r.RFQID = SS.RFQID
	WHERE r.CSDRFQCode = @CSDRFQCode
	AND( LOWER(LS.SupplierNumber) Like '%' + LOWER(@SearchString) + '%' OR @SearchString = ''
	OR LOWER(LS.LegalName) Like '%' + LOWER(@SearchString) + '%' OR @SearchString = '')
	--AND (LS.UnInvited = 0 or LS.UnInvited IS NULL)
	--AND LS.MDRFQItemDetailQuotationStatusID = 2
		AND LS.ResponseReceived = 1

	select
			[OOsRFQCode],
			[ValidityDate],
			[ClosingDate],
			[AwardDate],
			[MDRFQCancellationReasonID],
			[OOSName],
			[Email],
			[Title],
			[SendNotification],
			[RFQAwarded],
			[SupplierNumber],
			[ResponseReceived],
			[Description],
			[TradingName],
			[AwardedTo],
			[Name],
			[Surname],
			[CellphoneNumber],
			[EmailAddress],
			DateEmailSentOnAwarded,
			DateEmailSentOnNotAwarded,
			[PriceQuoted],
			TaxStatus,
			IsGovEmp,
			IsSupplierRestricted,
			IsAnyDirectorRestricted,
			TaxValidationResponseMsg,
			SupplierRegistrationSecurityNumber,
			MDRFQItemDetailQuotationStatusID,
			PossibleCollusion,	
			IndirectPossibleDirectorCollusion,
			MasterBBBEEDetailsID,
			BBBEEStatusID,
			BBBEEStatusLevelOfContributorID,

			InvitedSuppliersCount, -- Invited suppliers
			QuotationsReceivedCount,
			QuotationsReceivedPercentage
	From 
		@RFQAwardingSuppliers
        
END
GO

USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetLinkSupplierRFQListByRFQID]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Adolf Mapadimeng
-- Create date:
-- Description:	Selects a list of all LinkSupplierRFQ for the search criteria
-- GetLinkSupplierRFQListSearch @SearchValue  = 3227
 --update [LinkSupplierRFQ] set CreatedUserID = 3227
-- =============================================
CREATE   PROCEDURE [dbo].[GetLinkSupplierRFQListByRFQID]
(
	@RFQID int
)
AS
BEGIN
	SET NOCOUNT ON;

	SELECT
        l.[LinkSupplierRFQID],
        l.[RFQID],
        l.[MasterSupplierIdentificationID],
        l.[MDSupplierRFQStatusID],
        l.[CreatedUserID],
        l.[CreatedDate],
        l.[EditUserID],
        l.[EditDate],
        l.[Deleted],

		l.SearchUserID,
		l.RowNumber,
		l.SearchDateTime,
		l.SupplierNumber,
		l.LegalName,
		l.TradingName,
		l.Name,
		l.Surname,
		l.EmailAddress,
		l.CellphoneNumber,

		r.OOSPublisherID,
		r.OOsRFQCode,
		r.CSDRFQCode,
		r.Title,
		r.RFQDistributorUserID,
		r.GeneralInformation,
		r.StartDate,
		r.ClosingDate,
		g.Name as 'OOSname',
        
		c.Name as 'DistributorName',
		c.Surname as 'DistributorSurname',
		c.CellphoneNumber as 'DistributorCellphoneNumber',
		c.Email as 'DistributorEmail',
		l.RespondToThisRFQ,
		l.ReasonForNotResponding,
		l.Handpicked,
		m.[Name] as SupplierMotivation,

	   (select top 1 cast(mt.IsValidCertificate as bit) 
		from LinkMasterSupplierTax lmst
		inner join MasterTax mt on lmst.MasterTaxID=mt.MasterTaxID
		inner join MasterSupplierIdentification msii on msii.MasterSupplierIdentificationID = lmst.MasterSupplierID
		Where msii.SupplierNumber = l.SupplierNumber
		order by mt.LastValidationDate desc) as TaxStatus,
		cast((CASE WHEN (SELECT count(*)  FROM vSupplierDirectorFlag vGovEmp
								INNER JOIN [MasterOwnership] mo on mo.MasterOwnershipID = vGovEmp.MasterOwnershipID 
								AND NOT (vGovEmp.SupplierClassificationID = 4 AND vGovEmp.SupplierSubClassificationID = 15)
								AND vGovEmp.SupplierClassificationID NOT IN (6,5)
								WHERE SupplierNumber = l.SupplierNumber) = 0 THEN 0 ELSE 1 END) as bit) as IsGovEmp,
	    --dbo.IsGovEmployee(LS.SupplierNumber) as IsGovEmp,
		cast(dbo.IsRestrictedSupplier(l.SupplierNumber) as bit) as IsSupplierRestricted,
		cast(dbo.IsTheAnyDirectorRestricted(l.SupplierNumber) as bit) as IsAnyDirectorRestricted,
	   (select top 1 mt.ValidationResponse
		from LinkMasterSupplierTax lmst
		inner join MasterTax mt on lmst.MasterTaxID=mt.MasterTaxID
		inner join MasterSupplierIdentification msii on msii.MasterSupplierIdentificationID = lmst.MasterSupplierID
		Where msii.SupplierNumber = l.SupplierNumber
		order by mt.LastValidationDate desc) as TaxValidationResponseMsg,
		(select top 1 msii.SupplierRegistrationSecurityNumber
		FRom MasterSupplierIdentification msii
		Where msii.SupplierNumber = l.SupplierNumber) as SupplierRegistrationSecurityNumber,
		r.MDRFQItemDetailQuotationStatusID,
		dbo.CheckDirectPossibleDirectorCollusion(l.SupplierNumber, r.RFQID) as PossibleCollusion,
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
				(LMSBD.MasterSupplierIdentificationID =  (select top 1 MasterSupplierIdentificationID from MasterSupplierIdentification msi where msi.SupplierNumber = l.SupplierNumber))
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
				(LMSBD.MasterSupplierIdentificationID = (select top 1 MasterSupplierIdentificationID from MasterSupplierIdentification msi where msi.SupplierNumber = l.SupplierNumber))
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
				(LMSBD.MasterSupplierIdentificationID = (select top 1 MasterSupplierIdentificationID from MasterSupplierIdentification msi where msi.SupplierNumber = l.SupplierNumber))
			AND MBD.CertificateTypeID <> 4 	) as BBBEEStatusLevelOfContributorID

	FROM
        [LinkSupplierRFQ] l
		INNER JOIN RFQ r on r.RFQID = l.RFQID 
		INNER JOIN MDGovernmentType g on g.GovernmentTypeID = r.OOSPublisherID
		LEFT JOIN ContactDetails c on c.UserID = r.RFQDistributorUserID
		LEFT JOIN MDRFQIncludeSupplierMotivation m on l.MDRFQIncludeSupplierMotivationID = m.MDRFQIncludeSupplierMotivationID
	WHERE
		r.RFQID = @RFQID
		AND
		(l.UnInvited = 0
		OR
		l.UnInvited IS null)
        
END
GO

USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetSupplierIdentificationDetails]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[GetSupplierIdentificationDetails] 
(
	@SupplierRestrictionID VARCHAR(500)
)
AS
BEGIN
	SET NOCOUNT ON;

	SELECT
		srs.Name as [Status],
		arr.Reason,
		sr.CreatedDate,
		sr.CreatedUserID,
		sr.EditDate,
		(select Email from ContactDetails where UserID = sr.CreatedUserID) as CreatedBy,
		(select Email from ContactDetails where UserID = sr.EditUserID) as EditedBy,
		ssc.Name as SupplierSubType,
		msi.MasterSupplierIdentificationID SupplierIdentificationID,
		msd.LegalName,
		msd.TradingName,
		msi.SupplierNumber,
		sc.Name as SupplierType,
		c.Name as CountryOfOriginID,
		CASE    
			WHEN msd.idtypeid = 1	THEN msd.SAIDNumber
			WHEN msd.idtypeid =2	THEN msd.ForeignIDNumber
			WHEN msd.idtypeid =3	THEN msd.ForeignPassportNumber
			WHEN msd.idtypeid =4	THEN msd.SACompanyNumber
			WHEN msd.idtypeid =5	THEN msd.ForeignCompanyRegistrationNumber
			WHEN msd.idtypeid =6	THEN msd.InternationalSecuritiesIdentificationNumber
			WHEN msd.idtypeid =7	THEN msd.SATrustRegistrationNumber
			WHEN msd.idtypeid =8	THEN msd.ForeignTrustRegistrationNumber
			WHEN msd.idtypeid =9	THEN msd.WorkPermitNumber
			WHEN msd.idtypeid =11	THEN msd.NonProfitOrganisationNumber
			ELSE msd.SAIDNumber 
		END as IdentificationNumber,
		id.Name as IdentificationType,
		msi.MasterSupplierIdentificationID SupplierIdentificationID,
		sr.SupplierRestrictionID,
		sr.GMCRefNumber,
		sr.MDSupplierRestrictionStatusID,
		sr.MDSupplierRestrictionTypeID,
		sr.MDSupplierRestrictionRejectionReasonID,
		sr.MDGovermentTypeID,
		sr.ConfirmSupplierRemoval,
		sr.DateRemoval,
		sr.ApplyToAllDate,
		sr.ApplyToAllReason,
		sr.RemovalEffectiveDate,
		sr.MDSupplierRestrictionRemovalReasonID,
		sr.DateInstruction,
		sr.PeriodFrom,
		gtS.[Name] as MDGovernmentName,
		(SELECT TOP 1 Email FROM ContactDetails WHERE UserId =  sr.CreatedUserID) as RestrictioCreater,
		(CASE WHEN CHARINDEX('@', AuthorisedBy) = 0 THEN	(SELECT TOP 1 Email FROM ContactDetails WHERE UserId =   sr.AuthorisedBy) ELSE AuthorisedBy END)  as RestrictioAuthoriser, 
		(select
									   distinct  
										stuff((
											select ',' + u.EmailAddress
											from SupplierRestrictionEmails u
											where u.SupplierRetrictionID = @SupplierRestrictionID
											order by u.EmailAddress
											for xml path('')
										),1,1,'') as EmailList
									from SupplierRestrictionEmails) as NotificationEmailList
	FROM 
		[MasterSupplierIdentification] msi WITH(NOLOCK)
		INNER JOIN MDSupplierState SS  WITH(NOLOCK) ON SS.SupplierStateID = msi.SupplierStateID
		INNER JOIN [MasterSupplierDetail] msd WITH(NOLOCK) ON msd.[MasterSupplierIdentificationID] = msi.[MasterSupplierIdentificationID]
		INNER JOIN MDSupplierClassification sc on sc.SupplierClassificationID = msd.SupplierClassificationID
		INNER JOIN MDGovernmentType gt on gt.GovernmentTypeID = msd.GovernmentTypeID
		INNER JOIN MDIDType id on id.IDTypeID = msd.IDTypeID
		LEFT JOIN [dbo].[MDSupplierSubClassification] ssc on ssc.SupplierSubClassificationID = msd.SupplierSubClassificationID
		LEFT JOIN SupplierRestriction sr on msi.SupplierNumber = sr.SupplierNumber
		LEFT JOIN MDSupplierRestrictionStatus srs on srs.MDSupplierRestrictionStatusID = sr.MDSupplierRestrictionStatusID
		INNER JOIN MDGovernmentType gtS on sr.[MDGovermentTypeID] = gtS.GovernmentTypeID
	    INNER JOIN MDCountry c on c.CountryID = msd.CountryOfOriginID
		LEFT JOIN MDAuthorizerRejectionReason arr on sr.MDAuthorizerRejectionReasonID = arr.MDAuthorizerRejectionReasonID
	WHERE sr.SupplierRestrictionID = @SupplierRestrictionID

END
GO

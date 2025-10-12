USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTSupplierRestrictionDetailsList]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE  PROCEDURE [dbo].[RPTSupplierRestrictionDetailsList]
(
	@supplierRestrictionId varchar(200)
)
AS
BEGIN

	select  srl.GMCRefNumber
		,sr.SupplierNumber
		,sr.LegalName
		,sr.TradingName
		,sr.SupplierType
		,sr.SupplierSubType
		,id.Name AS IdType
		,sr.IdentificationNumber
		 ,srl.PeriodFrom
		 ,srl.PeriodTo
		,srl.DateInstruction
		,gt.Name as RestrictiongOoS
		,srt.Name as RestrictionType
		,srrr.Reason
		,CASE WHEN srs.EventCode = 'REMOVAL_CREATED' THEN rs.[Name] 
		 WHEN srs.EventCode = 'REMOVAL_AWAITING' THEN rs.[Name]
		 WHEN srs.EventCode = 'REMOVAL_AUTHORISED' THEN rs.[Name]
		 WHEN srs.EventCode = 'REMOVED' THEN rs.[Name] 
		 ELSE ''
		 END
		  as 'RemovalReason'
		,CASE 
		 WHEN srs.EventCode = 'REMOVAL_AWAITING' THEN sr.RemovalEffectiveDate
		 WHEN srs.EventCode = 'REMOVAL_AUTHORISED' THEN sr.RemovalEffectiveDate
		 WHEN srs.EventCode = 'REMOVED' THEN sr.RemovalEffectiveDate
		 ELSE NULL
		 END
		 as 'RemovalEfectiveDate'
		,case WHEN NOT EXISTS (
			select Email from ContactDetails where UserID = srl.CreatedUserID
         ) Then 'csd.rfqbatch@treasury.gov.za' Else (select Email from ContactDetails where UserID = srl.CreatedUserID) END As CreatedBy  
		,srl.CreatedDate as CreatedDate
		,CASE WHEN srs.EventCode != 'EXPIRED' THEN (CASE WHEN CHARINDEX('@', srl.AuthorisedBy) = 0 THEN (SELECT TOP 1 Email FROM ContactDetails WHERE UserId =   srl.AuthorisedBy) ELSE srl.AuthorisedBy END) 
		 ELSE ''
		 END as AuthorisedBy
		,CASE WHEN srs.EventCode != 'EXPIRED' THEN srl.AuthorisedDate
		 ELSE NULL
		 END as AuthorisedDate 
		,srs.[Name] as 'Status'
FROM SupplierRestrictionLog srl
INNER JOIN SupplierRestriction sr on sr.SupplierRestrictionID = srl.SupplierRestrictionID
INNER JOIN MDIDType id on id.IDTypeID = srl.IDTypeID
INNER JOIN MDGovernmentType gt on gt.GovernmentTypeID = srl.MDGovermentTypeID
INNER JOIN MDSupplierRestrictionType srt on srl.MDSupplierRestrictionTypeID = srt.MDSupplierRestrictionTypeID
INNER JOIN MDSupplierRestrictionStatus srs on srs.MDSupplierRestrictionStatusID = srl.MDSupplierRestrictionStatusID
INNER JOIN MDSupplierRestrictionRejectionReason srrr on srrr.MDSupplierRestrictionRejectionReasonID = srl.MDSupplierRestrictionRejectionReasonID
LEFT JOIN MDSupplierRestrictionRemovalReason rs on rs.MDSupplierRestrictionRemovalReasonID = sr.MDSupplierRestrictionRemovalReasonID
WHERE 
	srl.SupplierRestrictionID = @supplierRestrictionId
ORDER BY srl.LogID desc
END
GO

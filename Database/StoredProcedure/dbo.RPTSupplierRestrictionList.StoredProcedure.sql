USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTSupplierRestrictionList]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[RPTSupplierRestrictionList]
(
	@CreateDateFrom datetime,
	@CreateDateTo datetime,
	@RestrictionTypeId int,
	@ReasonId int,
	@StatusID int,
	@SupplierType varchar(200)
)
AS
BEGIN

	SELECT DISTINCT sr.GMCRefNumber
					,sr.SupplierNumber
					,sr.LegalName
					,sr.TradingName
					,sr.SupplierType
					,sr.SupplierSubType
					,id.Name AS IdType
					,sr.IdentificationNumber
					,sr.PeriodFrom
					,sr.PeriodTo
					,sr.DateInstruction
					,gt.Name as RestrictiongOoS
					,srt.Name as RestrictionType
					,srrr.Reason
					,(CASE WHEN srs.EventCode = 'REMOVAL_CREATED' THEN rs.[Name] 
					 WHEN srs.EventCode = 'REMOVAL_AWAITING' THEN rs.[Name]
					 WHEN srs.EventCode = 'REMOVAL_AUTHORISED' THEN rs.[Name]
					 WHEN srs.EventCode = 'REMOVED' THEN rs.[Name] 
					 ELSE ''
					 END)  as 'RemovalReason'
					,(CASE WHEN srs.EventCode = 'REMOVAL_CREATED' THEN sr.RemovalEffectiveDate
					 WHEN srs.EventCode = 'REMOVAL_AWAITING' THEN sr.RemovalEffectiveDate
					 WHEN srs.EventCode = 'REMOVAL_AUTHORISED' THEN sr.RemovalEffectiveDate
					 WHEN srs.EventCode = 'REMOVED' THEN sr.RemovalEffectiveDate 
					 ELSE NULL
					 END)  as 'RemovalEfectiveDate'
					,case WHEN NOT EXISTS (
						select Email from ContactDetails where UserID = sr.CreatedUserID
					) then 'csd.rfqbatch@treasury.gov.za' Else (select Email from ContactDetails where UserID = sr.CreatedUserID) END As CreatedBy
					,sr.CreatedDate
					,(CASE WHEN CHARINDEX('@', sr.AuthorisedBy) = 0 THEN (SELECT TOP 1 Email FROM ContactDetails WHERE UserId =   sr.AuthorisedBy) ELSE sr.AuthorisedBy END)  as AuthorisedBy 
	     			,sr.AuthorisedDate
					,srs.Name as Status
					,sr.SupplierRestrictionID
					,srs.SortingID
FROM SupplierRestriction sr
INNER JOIN SupplierRestrictionLog srl on srl.SupplierRestrictionID = sr.SupplierRestrictionID
INNER JOIN MDIDType id on id.IDTypeID = sr.IDTypeID
INNER JOIN MDGovernmentType gt on gt.GovernmentTypeID = sr.MDGovermentTypeID
INNER JOIN MDSupplierRestrictionType srt on sr.MDSupplierRestrictionTypeID = srt.MDSupplierRestrictionTypeID
INNER JOIN MDSupplierRestrictionStatus srs on srs.MDSupplierRestrictionStatusID = sr.MDSupplierRestrictionStatusID
LEFT JOIN MDSupplierRestrictionRejectionReason srrr on srrr.MDSupplierRestrictionRejectionReasonID = sr.MDSupplierRestrictionRejectionReasonID
LEFT JOIN MDSupplierRestrictionRemovalReason rs on rs.MDSupplierRestrictionRemovalReasonID = sr.MDSupplierRestrictionRemovalReasonID
WHERE 
	(sr.MDSupplierRestrictionRejectionReasonID = @ReasonId or @ReasonId IS NULL)
	AND (sr.MDSupplierRestrictionTypeID = @RestrictionTypeId or @RestrictionTypeId IS NULL)
	AND (sr.MDSupplierRestrictionStatusID = @StatusID or @StatusID IS NULL)
	AND (sr.SupplierType = @SupplierType or @SupplierType IS NULL)
	AND (
	(		CONVERT(Date,sr.CreatedDate , 103) >= CONVERT(Date,@CreateDateFrom , 103) 
			AND CONVERT(Date,sr.CreatedDate , 103) <= CONVERT(Date,@CreateDateTo , 103) )
			OR  COALESCE(@CreateDateFrom,@CreateDateTo) IS NULL
	) AND sr.Deleted = 0
ORDER BY srs.SortingID  ASC, sr.CreatedDate desc
END
GO

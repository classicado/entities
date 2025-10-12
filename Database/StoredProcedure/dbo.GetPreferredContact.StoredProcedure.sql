USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetPreferredContact]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Christo Steyn
-- Create date:
-- Description:	Selects a list of all RequestContact for a specified supplier
-- =============================================
CREATE PROCEDURE [dbo].[GetPreferredContact]
(
	@SupplierId Varchar(500)
)
AS
BEGIN
	SET NOCOUNT ON;

	SET @SupplierId = ISNULL(@SupplierId, 0)

	SELECT DISTINCT
    rc.RequestContactID ContactID,
	rc.IsPreferred,
	rc.IsActive,
	mdrs.Name RequestState,
    rc.Name,
    rc.Surname,
	rc.EmailAddress,
	rc.ContactTypeID,
	--mdct.Name ContactType,
    (SELECT STUFF( 
		               (SELECT ',' + mdcontype.Code
						  FROM LinkRequestContactType reqcontype WITH(NOLOCK)
						  JOIN dbo.MDContactType mdcontype WITH(NOLOCK) ON mdcontype.ContactTypeID = reqcontype.ContactTypeID
						 WHERE reqcontype.RequestContactID = rc.RequestContactID
						 GROUP BY mdcontype.Code
						 ORDER BY mdcontype.Code
					   FOR XML PATH('')), 1, 1, '')) commaSeparatedContactTypeId,
	(SELECT STUFF( (SELECT ',' + mdcontype.Name
						  FROM LinkRequestContactType reqcontype
						  JOIN dbo.MDContactType mdcontype ON mdcontype.ContactTypeID = reqcontype.ContactTypeID
						 WHERE reqcontype.RequestContactID = RC.RequestContactID
						 GROUP BY mdcontype.Name
						 ORDER BY mdcontype.Name
					   FOR XML PATH('')), 1, 1, '')) commaSeparatedContactTypes,
    rc.CellphoneNumber,
	rc.IDTypeID,
	mdit.Name IDType,
	rc.SAIDNumber,
	rc.ForeignIDNumber,
	rc.ForeignPassportNumber,
	rc.WorkPermit,
	lrcu.UserID as LinkedUserID         
FROM RequestContact rc  WITH(NOLOCK)
JOIN LinkRequestContact lrc WITH(NOLOCK) ON lrc.RequestContactID = rc.RequestContactID
JOIN RequestDetail rd WITH(NOLOCK) ON rd.RequestDetailID = lrc.RequestDetailID
LEFT JOIN LinkRequestContactUser lrcu WITH(NOLOCK) ON lrcu.RequestContactID = rc.RequestContactID
JOIN LinkRequestSupplier lrs WITH(NOLOCK) ON lrs.RequestID = rd.RequestID
JOIN Request r WITH(NOLOCK) ON r.RequestID = lrs.RequestID and r.RequestActionID <> 5
JOIN MDRequestState mdrs WITH(NOLOCK) ON mdrs.RequestStateID = rd.RequestStateID
LEFT JOIN LinkRequestContactType LRCT WITH (NOLOCK) ON lRCT.RequestContactID = RC.RequestContactID 
JOIN MDContactType mdct WITH(NOLOCK) ON mdct.ContactTypeID = LRCT.ContactTypeID
JOIN MDIDType mdit WITH(NOLOCK) ON mdit.IDTypeID = rc.IDTypeID
WHERE lrs.RequestSupplierIdentificationID = @SupplierId	AND rc.IsPreferred = 1
UNION
SELECT DISTINCT
    mc.MasterContactID ContactID,
	mc.IsPreferred,
	mc.IsActive,
	iif(mc.IsActive = 1, 'Active', 'InActive') RequestState,
    mc.Name,
    mc.Surname,
	mc.EmailAddress,
	mc.ContactTypeID,
	--mdct.Name ContactType,
	(SELECT STUFF(
		               (SELECT ',' + mdcontype.Code
						  FROM LinkMasterContactType reqcontype WITH(NOLOCK)
						  JOIN dbo.MDContactType mdcontype WITH(NOLOCK) ON mdcontype.ContactTypeID = reqcontype.ContactTypeID
						 WHERE reqcontype.MasterContactID = mc.MasterContactID
						 GROUP BY mdcontype.Code
						 ORDER BY mdcontype.Code
					   FOR XML PATH('')), 1, 1, ''))  commaSeparatedContactTypeId,
	(SELECT STUFF( (SELECT ',' + mdcontype.Name
						  FROM LinkMasterContactType mascontype
						  JOIN dbo.MDContactType mdcontype ON mdcontype.ContactTypeID = mascontype.ContactTypeID
						 WHERE mascontype.MasterContactID = MC.MasterContactID
						 GROUP BY mdcontype.Name
						 ORDER BY mdcontype.Name
					   FOR XML PATH('')), 1, 1, '')) commaSeparatedContactTypes,
    mc.CellphoneNumber,
	mc.IDTypeID,
	mdit.Name IDType,
	mc.SAIDNumber,
	mc.ForeignIDNumber,
	mc.ForeignPassportNumber,
	mc.WorkPermit,
	lmcu.UserID as LinkedUserID         
FROM MasterContact mc  WITH(NOLOCK)
INNER JOIN LinkMasterSupplierContact lmsc WITH(NOLOCK) ON lmsc.MasterContactID = mc.MasterContactID
LEFT JOIN LinkMasterContactUser lmcu WITH(NOLOCK) ON lmcu.MasterContactID = mc.MasterContactID
LEFT JOIN RequestSupplierIdentification A WITH(NOLOCK) ON A.MasterSupplierIdentificationID = lmsc.MasterSupplierID and A.MasterSupplierIdentificationID IS NULL	
LEFT JOIN LinkMasterContactType LMCT WITH (NOLOCK) ON LMCT.MasterContactID = MC.MasterContactID
JOIN MDContactType mdct WITH(NOLOCK) ON mdct.ContactTypeID = LMCT.ContactTypeID
JOIN MDIDType mdit WITH(NOLOCK) ON mdit.IDTypeID = mc.IDTypeID
WHERE lmsc.MasterSupplierID = @SupplierId AND mc.IsPreferred = 1
ORDER BY Name
END

GO

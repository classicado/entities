USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetContactListSearch]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects a list of all RequestContact for the search criteria
-- =============================================
CREATE PROCEDURE [dbo].[GetContactListSearch]
(
	@SearchValue Varchar(500)
)
AS
BEGIN
	SET NOCOUNT ON;

	SET @SearchValue = ISNULL(@SearchValue, '')

	SELECT
        MC.MasterContactID ContactID,
        MC.MasterContactID,
		IsPreferred,
        Name,
        Surname,
        EmailAddress,
        TelephoneNumber,
        CellphoneNumber,
        FaxNumber,
        PreferredCommunicationMethodID,
		PreferCellphone,
		PreferEmail,
		PreferTelephone,
		PreferFax,
		PreferPostal,
		PreferSMS,
        TollFreeNumber,
        WebsiteAddress,
        MC.CreatedUserID,
        MC.CreatedDate,
        MC.EditUserID,
        MC.EditDate,
		IDTypeID,
		SAIDNumber,
		ForeignIDNumber,
		ForeignPassportNumber,
		WorkPermit,
		ContactTypeID,
		(SELECT STUFF( (SELECT ',' + mdcontype.Code
						  FROM LinkMasterContactType reqcontype WITH(NOLOCK)
						  JOIN dbo.MDContactType mdcontype WITH(NOLOCK) ON mdcontype.ContactTypeID = reqcontype.ContactTypeID
						 WHERE reqcontype.MasterContactID = MC.MasterContactID
						 GROUP BY mdcontype.Code
						 ORDER BY mdcontype.Code
					   FOR XML PATH('')), 1, 1, '')) commaSeparatedContactTypeId,
		(SELECT STUFF( (SELECT ',' + mdcontype.Name
						  FROM LinkMasterContactType reqcontype WITH(NOLOCK)
						  JOIN dbo.MDContactType mdcontype WITH(NOLOCK) ON mdcontype.ContactTypeID = reqcontype.ContactTypeID
						 WHERE reqcontype.MasterContactID = MC.MasterContactID
						 GROUP BY mdcontype.Name
						 ORDER BY mdcontype.Name
					   FOR XML PATH('')), 1, 1, '')) commaSeparatedContactTypes,
		isnull(LMCU.UserID,0) UserID,
		MSI.SupplierNumber,
		mc.CSDUser
	FROM
        MasterContact MC WITH(NOLOCK)
		LEFT JOIN LinkMasterContactUser LMCU WITH(NOLOCK) ON LMCU.MasterContactID = MC.MasterContactID
		JOIN LinkMasterSupplierContact LMSC WITH(NOLOCK) ON LMSC.MasterContactID = MC.MasterContactID
		JOIN MasterSupplierIdentification MSI WITH(NOLOCK) ON MSI.MasterSupplierIdentificationID = LMSC.MasterSupplierID
	WHERE
		(
			EmailAddress = @SearchValue
		)
	ORDER BY
		Name
END
GO

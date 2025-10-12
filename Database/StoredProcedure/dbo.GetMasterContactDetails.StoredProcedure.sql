USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMasterContactDetails]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects the details for the specified RequestContact
-- =============================================
CREATE PROCEDURE [dbo].[GetMasterContactDetails]
(
	@ContactID int
)
AS
BEGIN
	SET NOCOUNT ON;

	SELECT
        MasterContactID ContactID,
        IsPreferred,
        MasterContact.Name,
        Surname,
        EmailAddress,
        TelephoneNumber,
        CellphoneNumber,
        FaxNumber,
		mdct.ContactTypeID,
		mdct.Name ContactType,
		 (SELECT STUFF( (SELECT ',' + mdcontype.Name
						  FROM LinkMasterContactType mascontype
						  JOIN dbo.MDContactType mdcontype ON mdcontype.ContactTypeID = mascontype.ContactTypeID
						 WHERE mascontype.MasterContactID = MasterContact.MasterContactID
						 GROUP BY mdcontype.Name
						 ORDER BY mdcontype.Name
					   FOR XML PATH('')), 1, 1, '')) commaSeparatedContactType,
		mdit.IDTypeID,
		mdit.Name IDType,
		SAIDNumber,
		ForeignIDNumber,
		ForeignPassportNumber,
		WorkPermit,
        PreferredCommunicationMethodID,
		ISNULL(PreferCellphone,0) PreferCellphone,
		ISNULL(PreferEmail,0) PreferEmail,
		ISNULL(PreferTelephone,0) PreferTelephone,
		ISNULL(PreferFax,0) PreferFax,
		ISNULL(PreferPostal,0) PreferPostal,
		ISNULL(PreferSMS,0) PreferSMS,
        TollFreeNumber,
        WebsiteAddress,
        CreatedUserID,
        CreatedDate,
        EditUserID,
        EditDate,
		MasterContactID,
		0 RequestContactID        
	FROM
        MasterContact WITH(NOLOCK)
		JOIN MDIDType mdit WITH(NOLOCK) ON mdit.IDTypeID = MasterContact.IDTypeID
		JOIN MDContactType mdct WITH(NOLOCK) ON mdct.ContactTypeID = MasterContact.ContactTypeID
	WHERE
		MasterContactID = @ContactID
END

GO

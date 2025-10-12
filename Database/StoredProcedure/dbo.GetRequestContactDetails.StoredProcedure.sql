USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetRequestContactDetails]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects the details for the specified RequestContact
-- =============================================
CREATE PROCEDURE [dbo].[GetRequestContactDetails]
(
	@RequestContactID int
)
AS
BEGIN
	SET NOCOUNT ON;

	SELECT
        RequestContactID ContactID,
        IsPreferred,
        rc.Name,
        Surname,
        EmailAddress,
        TelephoneNumber,
        CellphoneNumber,
        FaxNumber,
		rc.ContactTypeID,
		(SELECT STUFF( (SELECT ',' + mdcontype.Name
						  FROM LinkRequestContactType reqcontype
						  JOIN dbo.MDContactType mdcontype ON mdcontype.ContactTypeID = reqcontype.ContactTypeID
						 WHERE reqcontype.RequestContactID = rc.RequestContactID
						 GROUP BY mdcontype.Name
						 ORDER BY mdcontype.Name
					   FOR XML PATH('')), 1, 1, '')) ContactType,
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
		ISNULL(MasterContactID,0) MasterContactID,
		RequestContactID        
	FROM
        RequestContact rc WITH(NOLOCK)
		JOIN MDIDType mdit WITH(NOLOCK) ON mdit.IDTypeID = rc.IDTypeID
	WHERE
		RequestContactID = @RequestContactID
END

GO

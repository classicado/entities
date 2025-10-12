USE [CentralSupplierMaster_Prod]
GO
/****** Object:  View [dbo].[DocumentValidationNotification_SupplierBidOfficeContacts]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
CREATE   VIEW [dbo].[DocumentValidationNotification_SupplierBidOfficeContacts]
AS
SELECT DISTINCT
    lmsc.MasterSupplierID AS MasterSupplierIdentificationID,
    mc.Name AS ContactName,
    mc.Surname AS ContactSurname,
    mc.EmailAddress,
    ISNULL(u.UserID, c.UserID) AS UserID,
    mc.IsActive
FROM MasterContact mc WITH (NOLOCK)
INNER JOIN LinkMasterSupplierContact lmsc WITH (NOLOCK)
    ON lmsc.MasterContactID = mc.MasterContactID
LEFT JOIN LinkMasterContactType lmct WITH (NOLOCK)
    ON lmct.MasterContactID = mc.MasterContactID
INNER JOIN MDContactType mdct WITH (NOLOCK)
    ON mdct.ContactTypeID = lmct.ContactTypeID
    AND mdct.Name = 'Bid Office'
LEFT JOIN LinkMasterContactUser u WITH (NOLOCK)
    ON u.MasterContactID = mc.MasterContactID
LEFT JOIN ContactDetails c WITH (NOLOCK)
    ON c.Email = mc.EmailAddress
WHERE mc.IsActive = 1
GO

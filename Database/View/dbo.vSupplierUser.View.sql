USE [CentralSupplierMaster_Prod]
GO
/****** Object:  View [dbo].[vSupplierUser]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO



-- =============================================
-- Author:		Jacob Teunissen
-- Create date: 2016-10-01
-- Description:	View of supplier users incl birth year and decade
-- =============================================

CREATE VIEW [dbo].[vSupplierUser]
AS
SELECT        dbo.MasterSupplierIdentification.SupplierNumber, dbo.MasterSupplierIdentification.IsActive, dbo.[User].UserID, dbo.ContactDetails.Email, dbo.ContactDetails.Name, dbo.ContactDetails.Surname, 
                         dbo.ContactDetails.TelephoneNumber, dbo.ContactDetails.CellphoneNumber, dbo.ContactDetails.SAIDNumber, dbo.ContactDetails.ForeignIDNumber, dbo.ContactDetails.ForeignPassportNumber, 
                         dbo.ContactDetails.WorkPermit,LEFT(dbo.ContactDetails.SAIDNumber,2) AS BIRTHYEAR
						 ,ROUND(LEFT(dbo.ContactDetails.SAIDNumber,2),-1) AS BIRTHDECADE
FROM            dbo.MasterSupplierIdentification INNER JOIN
                         dbo.LinkMasterSupplierUser ON dbo.MasterSupplierIdentification.MasterSupplierIdentificationID = dbo.LinkMasterSupplierUser.MasterSupplierIdentificationID INNER JOIN
                         dbo.[User] ON dbo.LinkMasterSupplierUser.UserID = dbo.[User].UserID INNER JOIN
                         dbo.ContactDetails ON dbo.[User].UserID = dbo.ContactDetails.UserID
						 where dbo.ContactDetails.IDTypeID=1
						 

GO

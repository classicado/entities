USE [CentralSupplierMaster_Prod]
GO
/****** Object:  View [dbo].[vSupplierDirectors_X]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE VIEW [dbo].[vSupplierDirectors_X]
AS
SELECT         dbo.MasterOwnership.MasterOwnershipID, dbo.MasterSupplierIdentification.MasterSupplierIdentificationID, dbo.MasterSupplierIdentification.SupplierNumber, dbo.MasterOwnership.IDTypeID, 
                         dbo.MDIDType.Name AS IDType, dbo.MasterOwnership.Name, dbo.MasterOwnership.Surname, dbo.MasterOwnership.SAIDNumber, dbo.MasterOwnership.ForeignIDNUmber, 
                         dbo.MasterOwnership.ForeignPassportNumber, dbo.MasterOwnership.WorkPermitNumber, dbo.MasterOwnership.IsActive, dbo.MasterOwnership.LastValidationDate
FROM            dbo.MasterOwnership INNER JOIN
                         dbo.MDIDType ON dbo.MasterOwnership.IDTypeID = dbo.MDIDType.IDTypeID INNER JOIN
                         dbo.LinkMasterSupplierOwnership ON dbo.MasterOwnership.MasterOwnershipID = dbo.LinkMasterSupplierOwnership.MasterOwnershipID INNER JOIN
                         dbo.MasterSupplierIdentification ON dbo.LinkMasterSupplierOwnership.MasterSupplierID = dbo.MasterSupplierIdentification.MasterSupplierIdentificationID
WHERE        (dbo.MasterSupplierIdentification.IsActive = 1)
GO

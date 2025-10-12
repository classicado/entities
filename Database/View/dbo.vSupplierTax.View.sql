USE [CentralSupplierMaster_Prod]
GO
/****** Object:  View [dbo].[vSupplierTax]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO


-- =============================================
-- Author:		Jacob Teunissen
-- Create date: 2016-10-01
-- Description:	View of supplier tax
-- =============================================

CREATE VIEW [dbo].[vSupplierTax]
AS
SELECT        MasterSupplierIdentification.SupplierNumber, MasterSupplierIdentification.IsActive, MasterSupplierIdentification.CreatedDate, MasterSupplierIdentification.EditDate, 
                         MDSupplierClassification.Name AS SupplierClassificationName, MDIDType.Name AS IDTypeName, MasterSupplierDetail.LegalName, MasterSupplierDetail.SAIDNumber, 
                         MasterSupplierDetail.SACompanyNumber, MasterTax.IsRegistered, MasterTax.ValidationResponse, MasterTax.IsValidCertificate
FROM            LinkMasterSupplierTax INNER JOIN
                         MasterTax ON LinkMasterSupplierTax.MasterTaxID = MasterTax.MasterTaxID INNER JOIN
                         MasterSupplierIdentification INNER JOIN
                         MasterSupplierDetail ON MasterSupplierIdentification.MasterSupplierIdentificationID = MasterSupplierDetail.MasterSupplierIdentificationID ON 
                         LinkMasterSupplierTax.MasterSupplierID = MasterSupplierIdentification.MasterSupplierIdentificationID INNER JOIN
                         MDSupplierClassification ON MasterSupplierDetail.SupplierClassificationID = MDSupplierClassification.SupplierClassificationID INNER JOIN
                         MDIDType ON MasterSupplierDetail.IDTypeID = MDIDType.IDTypeID


GO

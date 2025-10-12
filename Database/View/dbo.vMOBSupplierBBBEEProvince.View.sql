USE [CentralSupplierMaster_Prod]
GO
/****** Object:  View [dbo].[vMOBSupplierBBBEEProvince]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE VIEW [dbo].[vMOBSupplierBBBEEProvince]
AS
SELECT					 dbo.MasterSupplierIdentification.MasterSupplierIdentificationID, mdp.ProvinceID, dbo.MasterSupplierIdentification.SupplierNumber, dbo.MasterSupplierIdentification.IsActive, dbo.MDBBBEECertificateType.Name AS CertificateType, dbo.MDBBBEEVerificationRegulator.Name AS Regulator, 
                         dbo.MDBBBEESectorCharter.Name AS SectorCharter, dbo.MDBBBEEStatusLevelOfContributor.Name AS StatusLevel, dbo.MasterBBBEEDetails.BlackOwnership, 
                         dbo.MasterBBBEEDetails.BlackWomanOwnership, dbo.MasterBBBEEDetails.IsAcceptUnderstandAffidavid, dbo.MasterBBBEEDetails.ValueAddingSupplier, dbo.MasterBBBEEDetails.EmpoweringSupplier, 
                         dbo.MDBBBEETotalAnnualTurnover.Name AS TotalAnnualTurnover, CASE WHEN dbo.MasterBBBEEDetails.MasterBBBEEDetailsID IS NULL 
                         THEN 'Not Captured' WHEN dbo.MasterBBBEEDetails.CertificateTypeID = 4 THEN 'No Certificate' WHEN dbo.MasterBBBEEDetails.BlackOwnership = 100 THEN 'Fully Black Owned' ELSE 'Other' END AS BlackOwned,
                          mdp.Name AS ProvinceName
FROM            dbo.MasterSupplierIdentification LEFT OUTER JOIN
                         dbo.LinkMasterSupplierBBBEEDetails ON dbo.MasterSupplierIdentification.MasterSupplierIdentificationID = dbo.LinkMasterSupplierBBBEEDetails.MasterSupplierIdentificationID LEFT OUTER JOIN
                         dbo.MasterBBBEEDetails ON dbo.LinkMasterSupplierBBBEEDetails.MasterBBBEEDetailsID = dbo.MasterBBBEEDetails.MasterBBBEEDetailsID LEFT OUTER JOIN
                         dbo.MDBBBEESectorCharter ON dbo.MasterBBBEEDetails.SectorCharterID = dbo.MDBBBEESectorCharter.SectorCharterID LEFT OUTER JOIN
                         dbo.MDBBBEEStatusLevelOfContributor ON dbo.MasterBBBEEDetails.BBBEEStatusLevelOfContributorID = dbo.MDBBBEEStatusLevelOfContributor.BBBEEStatusLevelOfContributorID LEFT OUTER JOIN
                         dbo.MDBBBEETotalAnnualTurnover ON dbo.MasterBBBEEDetails.TotalAnnualTurnoverID = dbo.MDBBBEETotalAnnualTurnover.TotalAnnualTurnoverID LEFT OUTER JOIN
                         dbo.MDBBBEEVerificationRegulator ON dbo.MasterBBBEEDetails.BBBEEVerificationRegulatorID = dbo.MDBBBEEVerificationRegulator.BBBEEVerificationRegulatorID LEFT OUTER JOIN
                         dbo.MDBBBEECertificateType ON dbo.MasterBBBEEDetails.CertificateTypeID = dbo.MDBBBEECertificateType.CertificateTypeID INNER JOIN
                         dbo.LinkMasterSupplierAddress AS la ON la.MasterSupplierID = dbo.MasterSupplierIdentification.MasterSupplierIdentificationID INNER JOIN
                         dbo.MasterAddress AS ma ON ma.MasterAddressID = la.MasterAddressID AND ma.IsPreferred = 1 INNER JOIN
                         dbo.MDProvince AS mdp ON mdp.ProvinceID = ma.ProvinceID
GO

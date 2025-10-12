USE [CentralSupplierMaster_Prod]
GO
/****** Object:  View [dbo].[vSupplierBBBEEAddress]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO








-- =============================================
-- Author:		Jacob Teunissen
-- Create date: 2016-10-01
-- Description:	View of supplier bee
-- =============================================

create VIEW [dbo].[vSupplierBBBEEAddress]
AS
SELECT       dbo.MasterSupplierIdentification.MasterSupplierIdentificationID, dbo.MasterSupplierIdentification.SupplierNumber, dbo.MasterSupplierIdentification.IsActive, dbo.MDBBBEECertificateType.Name AS CertificateType, dbo.MDBBBEEVerificationRegulator.Name AS Regulator, 
                         dbo.MDBBBEESectorCharter.Name AS SectorCharter
						 --, dbo.MDBBBEEStatusLevelOfContributor.Name AS StatusLevel
						 , iif(dbo.MasterBBBEEDetails.CertificateTypeID=4,'None',dbo.MDBBBEEStatusLevelOfContributor.Name) AS StatusLevel
						 , dbo.MasterBBBEEDetails.BlackOwnership, 
                         dbo.MasterBBBEEDetails.BlackWomanOwnership, dbo.MasterBBBEEDetails.IsAcceptUnderstandAffidavid, dbo.MasterBBBEEDetails.ValueAddingSupplier, dbo.MasterBBBEEDetails.EmpoweringSupplier, 
                         dbo.MDBBBEETotalAnnualTurnover.Name AS TotalAnnualTurnover, CASE WHEN dbo.MasterBBBEEDetails.MasterBBBEEDetailsID IS NULL 
                         THEN 'Not Captured' WHEN dbo.MasterBBBEEDetails.CertificateTypeID = 4 THEN 'No Certificate' WHEN dbo.MasterBBBEEDetails.BlackOwnership = 100 THEN 'Fully Black Owned' ELSE 'Other' END AS BlackOwned
						 ,dbo.MasterSupplierDetail.LegalName
						 ,dbo.MasterSupplierDetail.TradingName
						 ,dbo.MasterSupplierDetail.SAIDNumber
						 ,dbo.MasterSupplierDetail.SACompanyNumber
						 ,dbo.MDIDType.Name [IDType]
						 ,iif(dbo.MasterBBBEEDetails.BlackOwnership>=50.5,'Black Owned', iif(dbo.MasterBBBEEDetails.BlackOwnership is null,NULL,'Not Black Owned' )) [Black Owned]
						 ,SUPPLIERADDRESS.*
FROM            dbo.MasterSupplierIdentification 
					inner JOIN dbo.MasterSupplierDetail ON dbo.MasterSupplierDetail.MasterSupplierIdentificationID=dbo.MasterSupplierIdentification.MasterSupplierIdentificationID
					LEFT OUTER JOIN MDIDType ON MDIDType.IDTypeID=dbo.MasterSupplierDetail.IDTypeID
					LEFT OUTER JOIN dbo.LinkMasterSupplierBBBEEDetails ON dbo.MasterSupplierIdentification.MasterSupplierIdentificationID = dbo.LinkMasterSupplierBBBEEDetails.MasterSupplierIdentificationID LEFT OUTER JOIN
                         dbo.MasterBBBEEDetails ON dbo.LinkMasterSupplierBBBEEDetails.MasterBBBEEDetailsID = dbo.MasterBBBEEDetails.MasterBBBEEDetailsID LEFT OUTER JOIN
                         dbo.MDBBBEESectorCharter ON dbo.MasterBBBEEDetails.SectorCharterID = dbo.MDBBBEESectorCharter.SectorCharterID LEFT OUTER JOIN
                         dbo.MDBBBEEStatusLevelOfContributor ON dbo.MasterBBBEEDetails.BBBEEStatusLevelOfContributorID = dbo.MDBBBEEStatusLevelOfContributor.BBBEEStatusLevelOfContributorID LEFT OUTER JOIN
                         dbo.MDBBBEETotalAnnualTurnover ON dbo.MasterBBBEEDetails.TotalAnnualTurnoverID = dbo.MDBBBEETotalAnnualTurnover.TotalAnnualTurnoverID LEFT OUTER JOIN
                         dbo.MDBBBEEVerificationRegulator ON dbo.MasterBBBEEDetails.BBBEEVerificationRegulatorID = dbo.MDBBBEEVerificationRegulator.BBBEEVerificationRegulatorID LEFT OUTER JOIN
                         dbo.MDBBBEECertificateType ON dbo.MasterBBBEEDetails.CertificateTypeID = dbo.MDBBBEECertificateType.CertificateTypeID
						 outer apply
						 (
							select --* 
								MA1.MasterAddressID
								,MA1.IsActive [AddressActive]
								,MA1.AddressLine1	SupplierAddressLine1
								,MA1.AddressLine2	SupplierAddressLine2
								,C.Name [CountryName]
								,P.Name [ProvinceName]
								,D.Name [DistrictName]
								,M.Name [MunicipalityName]
								,CI.Name [CityName]
								,S.Name [SuburbName]
							from LinkMasterSupplierAddress la1
								inner join MasterAddress ma1 on ma1.MasterAddressID=la1.MasterAddressID
								INNER JOIN MDCountry C ON MA1.CountryID = C.CountryID
								INNER JOIN MDProvince P ON MA1.ProvinceID = P.ProvinceID 
								INNER JOIN MDDistrict D ON MA1.DistrictID = D.DistrictID 
								INNER JOIN MDMunicipality M ON MA1.MunicipalityID=M.MunicipalityID
								INNER JOIN MDCity CI ON MA1.CityID = CI.CityID
								INNER JOIN MDSuburb S ON MA1.SuburbID = S.SuburbID 
							where la1.MasterSupplierID=dbo.MasterSupplierIdentification.MasterSupplierIdentificationID
						 )SUPPLIERADDRESS




GO

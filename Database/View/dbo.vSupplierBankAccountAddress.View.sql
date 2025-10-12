USE [CentralSupplierMaster_Prod]
GO
/****** Object:  View [dbo].[vSupplierBankAccountAddress]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO













-- =============================================
-- Author:		Jacob Teunissen
-- Create date: 2016-10-01
-- Description:	View of supplier bank accounts
-- =============================================

CREATE VIEW [dbo].[vSupplierBankAccountAddress]
AS
SELECT        dbo.MasterSupplierIdentification.MasterSupplierIdentificationID,dbo.MasterSupplierIdentification.IsActive [SupplierActive], dbo.MasterSupplierIdentification.SupplierNumber, dbo.MasterBankAccount.BankName, dbo.MasterBankAccount.BranchNumber, 
                         dbo.MasterBankAccount.BranchName
						 --, dbo.MasterBankAccount.AccountNumber
						 , STUFF(dbo.MasterBankAccount.AccountNumber, 1, 5, 'xxxxx') AccountNumber
						 , dbo.MasterBankAccount.AccountHolder, dbo.MasterBankAccount.IsPreferredAccount, dbo.MasterBankAccount.IsActive, 
                         dbo.MasterBankAccount.CreatedUserID, dbo.MasterBankAccount.CreatedDate, dbo.MasterBankAccount.EditUserID, dbo.MasterBankAccount.EditDate EditDateTime, dbo.MasterBankAccount.BankVerificationDate, 
                         dbo.MasterBankAccount.BankID, dbo.MasterBankAccount.IsForeignBankAccount, dbo.MasterBankAccount.AddressLine1, dbo.MasterBankAccount.AddressLine2, dbo.MasterBankAccount.CountryID, 
                         dbo.MasterBankAccount.PostalCode, dbo.MasterBankAccount.FirstName, dbo.MasterBankAccount.Initials, dbo.MasterBankAccount.LastName, dbo.MasterBankAccount.Title, 
                         dbo.MDBankVerificationStatus.Name AS BankVerificationStatusName, dbo.MasterBankAccount.MasterBankAccountID, DATEDIFF(Day, dbo.MasterBankAccount.EditDate, GETDATE()) AS DaysOld, 
                         dbo.MDSupplierClassification.Name AS SupplierType, dbo.MDSupplierSubClassification.Name AS SupplierSubType
						 ,convert(date,dbo.MasterSupplierIdentification.EditDate) EditDate
						 ,dbo.MasterBankAccount.IsIdentifierLinkedAtBank
						 ,dbo.MasterSupplierDetail.SACompanyNumber
						 ,dbo.MasterSupplierDetail.SAIDNumber
						 ,dbo.MasterSupplierDetail.SATrustRegistrationNumber
						 ,dbo.MasterSupplierDetail.NonProfitOrganisationNumber
						 ,dbo.MasterSupplierDetail.ForeignPassportNumber
						 ,dbo.MasterSupplierDetail.ForeignIDNumber
						 ,dbo.MasterSupplierDetail.ForeignCompanyRegistrationNumber
						 ,g.Name [GovernmentType]
						 ,BS2.Name BankVerificationStatus2Name
						 ,dbo.MasterSupplierDetail.OoSIDNumber
						 ,dbo.MasterBankAccount.IsPersonalAccount
						 ,dbo.MasterSupplierDetail.LegalName
						 ,dbo.MasterSupplierDetail.TradingName
						 ,SUPPLIERADDRESS.*
FROM            dbo.MDSupplierClassification INNER JOIN
                         dbo.MasterSupplierIdentification INNER JOIN
                         dbo.MasterSupplierDetail ON dbo.MasterSupplierIdentification.MasterSupplierIdentificationID = dbo.MasterSupplierDetail.MasterSupplierIdentificationID INNER JOIN
                         dbo.LinkMasterBankAccount ON dbo.MasterSupplierIdentification.MasterSupplierIdentificationID = dbo.LinkMasterBankAccount.MasterSupplierIdentificationID INNER JOIN
                         dbo.MasterBankAccount ON dbo.LinkMasterBankAccount.MasterBankAccountID = dbo.MasterBankAccount.MasterBankAccountID ON 
                         dbo.MDSupplierClassification.SupplierClassificationID = dbo.MasterSupplierDetail.SupplierClassificationID 
						 INNER JOIN
                         dbo.MDSupplierSubClassification ON dbo.MasterSupplierDetail.SupplierSubClassificationID = dbo.MDSupplierSubClassification.SupplierSubClassificationID 
						 INNER JOIN MDGovernmentType g on g.GovernmentTypeID=MasterSupplierDetail.GovernmentTypeID
						 LEFT OUTER JOIN
                         dbo.MDBankVerificationStatus ON dbo.MasterBankAccount.BankVerificationStatusID = dbo.MDBankVerificationStatus.BankVerificationStatusID
						 LEFT JOIN dbo.MDBankVerificationStatus BS2 ON dbo.MasterBankAccount.BankVerificationStatusID2 = BS2.BankVerificationStatusID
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
						 --where dbo.MasterSupplierIdentification.IsActive=1










GO

USE [CentralSupplierMaster_Prod]
GO
/****** Object:  View [dbo].[vSupplierBankAccountResponse]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO





-- =============================================
-- Author:		Jacob Teunissen
-- Create date: 2016-10-01
-- Description:	View of supplier bank account response
-- =============================================

CREATE VIEW [dbo].[vSupplierBankAccountResponse]
AS
SELECT        dbo.MasterSupplierIdentification.MasterSupplierIdentificationID, dbo.MasterSupplierIdentification.SupplierNumber, dbo.MasterBankAccount.BankName, dbo.MasterBankAccount.BranchNumber, 
                         dbo.MasterBankAccount.BranchName
						 , STUFF(dbo.MasterBankAccount.AccountNumber, 1, 5, 'xxxxx') AccountNumber
						 , dbo.MasterBankAccount.AccountHolder, dbo.MasterBankAccount.IsPreferredAccount, dbo.MasterBankAccount.IsActive, 
                         dbo.MasterBankAccount.CreatedUserID, dbo.MasterBankAccount.CreatedDate, dbo.MasterBankAccount.EditUserID, dbo.MasterBankAccount.EditDate, dbo.MasterBankAccount.BankVerificationDate, 
                         dbo.MasterBankAccount.BankID, dbo.MasterBankAccount.IsForeignBankAccount, dbo.MasterBankAccount.AddressLine1, dbo.MasterBankAccount.AddressLine2, dbo.MasterBankAccount.CountryID, 
                         dbo.MasterBankAccount.PostalCode, dbo.MasterBankAccount.FirstName, dbo.MasterBankAccount.Initials, dbo.MasterBankAccount.LastName, dbo.MasterBankAccount.Title, 
                         dbo.MDBankVerificationStatus.Name AS BankVerificationStatusName, dbo.MasterBankAccount.MasterBankAccountID, DATEDIFF(Day, dbo.MasterSupplierIdentification.EditDate, GETDATE()) AS DaysOld, 
                         dbo.MDBankVerificationResponse.Name AS BankVerificationResponse, dbo.MasterBankAccountVerificationResponse.ResponseDate, dbo.MDSupplierClassification.Name AS SupplierType, 
                         dbo.MDSupplierSubClassification.Name AS SupplierSubType
						 ,dbo.MasterSupplierDetail.SAIDNumber
						 ,dbo.MasterSupplierDetail.SACompanyNumber
						 ,dbo.MasterSupplierDetail.SATrustRegistrationNumber
						 ,dbo.MasterSupplierDetail.NonProfitOrganisationNumber
						 ,dbo.MasterSupplierDetail.ForeignIDNumber
						 ,dbo.MasterSupplierDetail.ForeignPassportNumber
						 ,dbo.MasterSupplierDetail.ForeignCompanyRegistrationNumber
						 ,dbo.MasterSupplierDetail.ForeignTrustRegistrationNumber
						 ,dbo.MasterBankAccount.IsIdentifierLinkedAtBank
FROM            dbo.MasterBankAccountVerificationResponse INNER JOIN
                         dbo.MasterSupplierIdentification INNER JOIN
                         dbo.MasterSupplierDetail ON dbo.MasterSupplierIdentification.MasterSupplierIdentificationID = dbo.MasterSupplierDetail.MasterSupplierIdentificationID INNER JOIN
                         dbo.LinkMasterBankAccount ON dbo.MasterSupplierIdentification.MasterSupplierIdentificationID = dbo.LinkMasterBankAccount.MasterSupplierIdentificationID INNER JOIN
                         dbo.MasterBankAccount ON dbo.LinkMasterBankAccount.MasterBankAccountID = dbo.MasterBankAccount.MasterBankAccountID ON 
                         dbo.MasterBankAccountVerificationResponse.MasterBankAccountID = dbo.MasterBankAccount.MasterBankAccountID INNER JOIN
                         dbo.MDBankVerificationResponse ON dbo.MasterBankAccountVerificationResponse.BankVerificationResponseID = dbo.MDBankVerificationResponse.BankVerificationResponseID INNER JOIN
                         dbo.MDSupplierClassification ON dbo.MasterSupplierDetail.SupplierClassificationID = dbo.MDSupplierClassification.SupplierClassificationID INNER JOIN
                         dbo.MDSupplierSubClassification ON dbo.MasterSupplierDetail.SupplierSubClassificationID = dbo.MDSupplierSubClassification.SupplierSubClassificationID LEFT OUTER JOIN
                         dbo.MDBankVerificationStatus ON dbo.MasterBankAccount.BankVerificationStatusID = dbo.MDBankVerificationStatus.BankVerificationStatusID



GO

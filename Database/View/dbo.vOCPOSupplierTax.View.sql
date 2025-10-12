USE [CentralSupplierMaster_Prod]
GO
/****** Object:  View [dbo].[vOCPOSupplierTax]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO



-- =============================================
-- Author:		Jacob Teunissen
-- Create date: 2018-03-23
-- Description:	OCPO BI - View of supplier tax 
-- =============================================

CREATE VIEW [dbo].[vOCPOSupplierTax]
AS
	
	SELECT DISTINCT
		MSI.MasterSupplierIdentificationID
		,msi.SupplierNumber
		,MASTERTAX.*
	FROM MasterSupplierIdentification msi
	INNER JOIN MasterSupplierDetail msd ON msi.MasterSupplierIdentificationID=MSD.MasterSupplierIdentificationID
	OUTER APPLY
	(
		SELECT TOP 1 
		
			CASE WHEN mt.[IsRegistered] = 1 THEN 'true' WHEN mt.[IsRegistered] = 0 THEN 'false'END AS [IsRegistered]
			,CASE WHEN mt.IsVATVendor = 1 THEN 'true' WHEN mt.IsVATVendor = 0 THEN 'false'END AS IsVATVendor -- v2 2017-01-14
			,mt.[IncomeTaxNumber]
			,mt.[PAYENumber]
			,mt.[VATNumber]
			,CASE WHEN mt.TaxPinNumber <> '' THEN 'true' WHEN mt.TaxPinNumber is not null THEN 'true' ELSE 'false' END AS IsPINProvided -- v2 2017-01-14
			,CASE WHEN mt.[IsValidCertificate]= 1 THEN 'true' WHEN mt.[IsValidCertificate]= 0 THEN 'false' END AS [IsValidCertificate]
			,mt.[ValidationResponse]
			--,MasterTaxSub.[TaxClearanceCertificateExpiryDate] TaxComplianceStatusExpiryDate -- v2 2017-01-14
			,mt.[LastValidationDate] AS [LastVerificationDate]
			,'FuturePlaceHolder' [Field1] -- v2 2017-01-14
 			,'FuturePlaceHolder' [Field2] -- v2 2017-01-14
			,'FuturePlaceHolder' [Field3] -- v2 2017-01-14
            ,mt.CreatedDate
            ,mt.EditDate
		
		FROM [MasterTax] mt WITH (NOLOCK)
        iNNER JOIN [LinkMasterSupplierTax] lmt WITH (NOLOCK) ON lmt.MasterTaxID = mt.MasterTaxID
		WHERE LMT.MasterSupplierID=MSI.MasterSupplierIdentificationID
			ORDER BY mt.EditDate DESC
	)MASTERTAX

GO

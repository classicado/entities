USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[OOSGetMasterSupplierDetailsTaxV2]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		JEMAINE SHEZI
-- Create date: 2017-03-31
-- Description:	Get all supplier details by MasterSupplierNumber
-- USAGE exec [dbo].[OOSGetMasterSupplierDetailsTaxV2] 'MAAA0000001'
-- =============================================
CREATE PROCEDURE [dbo].[OOSGetMasterSupplierDetailsTaxV2]
(
	@MasterSupplierNumber VARCHAR(50)
)
AS
BEGIN
	SET NOCOUNT ON;
		SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;
	SELECT 
	mt.IsRegistered'IsRegistered'
	,mt.IsVATVendor'IsVATVendor'
	,mt.IncomeTaxNumber'IncomeTaxNumber'
	,mt.PAYENumber'PAYENumber'
	,mt.VATNumber'VATNumber'
	,NULL 'IsIDLinkedatSARS'
	,mt.IsValidCertificate'IsValidCertificate'
	,mt.ValidationResponse'ValidationResponse'
	,mt.LastValidationDate'LastVerificationDate'
	,'FuturePlaceHolder' AS 'Field1'
	,'FuturePlaceHolder' AS 'Field2'
	,'FuturePlaceHolder' AS 'Field3'
	,mt.CreatedDate'CreatedDate'
	,mt.EditDate'EditDate'

	FROM MasterTax mt WITH(NOLOCK)
	INNER JOIN LinkMasterSupplierTax lmst WITH(NOLOCK) ON lmst.MasterTaxID = mt.MasterTaxID
	INNER JOIN MasterSupplierIdentification MSI WITH(NOLOCK) ON lmst.MasterSupplierID = MSI.MasterSupplierIdentificationID
	LEFT JOIN MDTaxClearanceExemptionReason tcer WITH(NOLOCK) ON mt.TaxClearanceExemptionReasonID = tcer.TaxClearanceExemptionReasonID
	WHERE MSI.SupplierNumber = @MasterSupplierNumber
END
GO

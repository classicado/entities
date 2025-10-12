USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetBulkFileSubsetTax]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		RORY MCCRINDLE
-- Create date:
-- Description:	Get tax details by supplier number
-- USAGE exec [dbo].[GetBulkFileSubsetTax] 'MAAA0000001'
-- =============================================
CREATE PROCEDURE [dbo].[GetBulkFileSubsetTax]
(
	@MasterSupplierNumber VARCHAR(50)
)
AS
BEGIN
	SET NOCOUNT ON;
		SET Transaction Isolation Level Read Uncommitted;

	SELECT 
 	mt.MasterTaxID,
	mt.IncomeTaxNumber,
	mt.VATNumber,
	mt.PAYENumber,
	mt.TaxClearanceCertificateExpiryDate,
	mt.TaxClearanceCertificateNumber,
	tcer.Code[TaxClearanceExemptionReasonCode],
	tcer.Name[TaxClearanceExemptionReasonName],
	ISNULL(mt.IsTaxClearanceExemption,0)[IsTaxClearanceExemption],
	ISNULL(mt.IsTaxDeclarationAccepted,0)[IsTaxDeclarationAccepted],
	mt.IsActive,
	mt.IsRegistered,
	mt.LastValidationDate,
	mt.NextValidationDate,
	CONVERT(varchar,mt.CreatedDate,126) [CreatedDate],
	CONVERT(varchar,mt.EditDate,126) [EditDate],
	mt.ValidationResponse,
	mt.IsValidCertificate,
	mt.IsVATVendor 
	,NULL 'IsIDLinkedatSARS' 
	,   CONVERT(varchar,mt.LastValidationDate,126) 'LastVerificationDate'
	,'FuturePlaceHolder' AS 'Field1'
	,'FuturePlaceHolder' AS 'Field2'
	,'FuturePlaceHolder' AS 'Field3'
	FROM MasterTax mt WITH(NOLOCK)
	INNER JOIN LinkMasterSupplierTax lmst WITH(NOLOCK) ON lmst.MasterTaxID = mt.MasterTaxID
	INNER JOIN MasterSupplierIdentification MSI WITH(NOLOCK) ON lmst.MasterSupplierID = MSI.MasterSupplierIdentificationID
	LEFT JOIN MDTaxClearanceExemptionReason tcer WITH(NOLOCK) ON mt.TaxClearanceExemptionReasonID = tcer.TaxClearanceExemptionReasonID
	WHERE MSI.SupplierNumber = @MasterSupplierNumber
 
END
GO

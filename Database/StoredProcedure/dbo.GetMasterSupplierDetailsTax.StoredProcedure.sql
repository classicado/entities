USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMasterSupplierDetailsTax]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[GetMasterSupplierDetailsTax]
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
	mt.CreatedDate,
	mt.EditDate,
	mt.ValidationResponse,
	mt.IsValidCertificate,
	mt.IsVATVendor,
	mt.IsNewTaxPayer
	FROM MasterTax mt WITH(NOLOCK)
	INNER JOIN LinkMasterSupplierTax lmst WITH(NOLOCK) ON lmst.MasterTaxID = mt.MasterTaxID
	INNER JOIN MasterSupplierIdentification MSI WITH(NOLOCK) ON lmst.MasterSupplierID = MSI.MasterSupplierIdentificationID
	LEFT JOIN MDTaxClearanceExemptionReason tcer WITH(NOLOCK) ON mt.TaxClearanceExemptionReasonID = tcer.TaxClearanceExemptionReasonID
	WHERE MSI.SupplierNumber = @MasterSupplierNumber
END
GO

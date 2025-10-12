USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetTaxDetails]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE  PROCEDURE [dbo].[GetTaxDetails]
(
	@RequestSupplierIdentificationID int,
	@MasterSupplierIdentificationID int
)
AS
BEGIN
	SET NOCOUNT ON;
	SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;

	CREATE TABLE #TaxDetails
	(
		SubsetStatus Varchar(50) null,
		TaxID Int Null,
		RequestTaxID Int Null,
		RequestID Int Null,
		MasterTaxID Int Null,
		TaxClearanceCertificateExpiryDate DateTime null,
		IncomeTaxNumber Varchar(50) null,
		VATNumber Varchar(50) null,
		PAYENumber Varchar(50) null,
		IsRegistered Bit null,
		LastValidationDate DateTime null,
		NextValidationDate datetime null,
		IsActive Bit null,
		IsValidCertificate Bit null,
		ValidationResponse Varchar(max) null,
		IncomeTaxStatusID INT null,
		IncomeTaxValidationResponse Varchar(max) null,
		PAYEStatusID INT null,
		PAYEValidationResponse Varchar(max) null,
		VATStatusID INT null,
		VATValidationResponse Varchar(max) null,
		IsNotify Bit Null,
		CreatedUserID Int Null,
		CreatedDate DateTime null,
		EditUserID int null,
		EditDate datetime null,
		IsVATVendor Bit Null,
		TaxPinNumber VARCHAR(100),
		[SubmitDate] datetime null,
		[IsNewTaxPayer] Bit null,
	)

	Insert Into #TaxDetails
	SELECT 
		   mdrs.Name SubsetStatus,
		   rt.RequestTaxID TaxID,
		   rt.RequestTaxID,
		   r.RequestID,
		   ISNULL(rt.MasterTaxID,0) MasterTaxID,
		   rt.TaxClearanceCertificateExpiryDate,
		   rt.IncomeTaxNumber,
		   rt.VATNumber,
		   rt.PAYENumber,
		   rt.IsRegistered,
		   rt.LastValidationDate,
		   rt.NextValidationDate,
		   rt.IsActive,
		   rt.IsValidCertificate,
		   rt.ValidationResponse,
		   rt.IncomeTaxStatusID ,
		   irts.ValidationResponse AS IncomeTaxValidationResponse, 
		   rt.PAYEStatusID,
		   prts.ValidationResponse AS PayeValidationResponse, 
		   rt.VATStatusID,
		   vrts.ValidationResponse AS VatValidationResponse, 
		   rt.IsNotify,
		   rt.CreatedUserID,
		   rt.CreatedDate,
		   rt.EditUserID,
		   rt.EditDate,
		   rt.IsVATVendor,
		   rt.TaxPinNumber,
		   ISNULL(rt.[SubmitDate], '1900/01/01') [SubmitDate],
		   rt.IsNewTaxPayer
	FROM RequestTax rt WITH(NOLOCK)
		JOIN LinkRequestTax lrt WITH(NOLOCK) ON lrt.RequestTaxID = rt.RequestTaxID
		JOIN RequestDetail rd WITH(NOLOCK) ON rd.RequestDetailID = lrt.RequestDetailID
		JOIN Request r WITH(NOLOCK) ON r.RequestID = rd.RequestID AND r.RequestStateID <> 5
		JOIN LinkRequestSupplier lrs WITH(NOLOCK) ON  lrs.RequestID = r.RequestID
		JOIN MDRequestState mdrs WITH(NOLOCK) ON mdrs.RequestStateID = rd.RequestStateID
		LEFT JOIN RequestTaxStatus irts WITH(NOLOCK) ON rt.IncomeTaxStatusID = irts.RequestTaxStatusID
		LEFT JOIN RequestTaxStatus prts WITH(NOLOCK) ON rt.PAYEStatusID = prts.RequestTaxStatusID
		LEFT JOIN RequestTaxStatus vrts WITH(NOLOCK) ON rt.VATStatusID = vrts.RequestTaxStatusID
	WHERE (lrs.RequestSupplierIdentificationID = @RequestSupplierIdentificationID AND @RequestSupplierIdentificationID > 0)

	Insert Into #TaxDetails
	SELECT 
		   iif(mt.IsActive=1,'Active','InActive') SubsetStatus,
		   mt.MasterTaxID TaxID,
		   0 RequestTaxID,
		   0 RequestID,
		   mt.MasterTaxID,
		   mt.TaxClearanceCertificateExpiryDate,
		   mt.IncomeTaxNumber,
		   mt.VATNumber,
		   mt.PAYENumber,
		   mt.IsRegistered,
		   mt.LastValidationDate,
		   mt.NextValidationDate,
		   mt.IsActive,
		   mt.IsValidCertificate,
		   mt.ValidationResponse,
		   mt.IncomeTaxStatusID,
		   imts.ValidationResponse AS IncomeTaxValidationResponse, 
		   mt.PAYEStatusID,
		   pmts.ValidationResponse AS PayeValidationResponse, 
		   mt.VATStatusID,
		   vmts.ValidationResponse AS VatValidationResponse, 
		   mt.IsNotify,
		   mt.CreatedUserID,
		   mt.CreatedDate,
		   mt.EditUserID,
		   mt.EditDate,
		   mt.IsVATVendor,
		   mt.TaxPinNumber,
		   '1900-01-01 00:00:00' AS [SubmitDate],
		   mt.IsNewTaxPayer
	FROM MasterTax mt WITH(NOLOCK)
		JOIN LinkMasterSupplierTax lmst WITH(NOLOCK) ON lmst.MasterTaxID = mt.MasterTaxID
		LEFT JOIN MasterTaxStatus imts WITH(NOLOCK) ON mt.IncomeTaxStatusID = imts.MasterTaxStatusID
		LEFT JOIN MasterTaxStatus pmts WITH(NOLOCK) ON mt.PAYEStatusID = pmts.MasterTaxStatusID
		LEFT JOIN MasterTaxStatus vmts WITH(NOLOCK) ON mt.VATStatusID = vmts.MasterTaxStatusID
	WHERE 
		(lmst.MasterSupplierID = @MasterSupplierIdentificationID AND @MasterSupplierIdentificationID > 0)
		AND mt.MasterTaxID NOT IN (SELECT MasterTaxID FROM #TaxDetails)

	SELECT 
		SubsetStatus,
		TaxID,
		RequestTaxID,
		RequestID,
		MasterTaxID,
		TaxClearanceCertificateExpiryDate,
		IncomeTaxNumber,
		VATNumber,
		PAYENumber,
		IsRegistered,
		LastValidationDate,
		NextValidationDate,
		IsActive,
		IsValidCertificate,
		ValidationResponse,
		IncomeTaxStatusID,
		ISNULL(IncomeTaxValidationResponse, '') AS IncomeTaxValidationResponse,
		PAYEStatusID,
		ISNULL(PAYEValidationResponse,'') AS PAYEValidationResponse ,
		VATStatusID,
		ISNULL(VATValidationResponse,'') AS VATValidationResponse,
		IsNotify,
		CreatedUserID,
		CreatedDate,
		EditUserID,
		EditDate,
		IsVATVendor,
		TaxPinNumber,
		SubmitDate,
		IsNewTaxPayer
	FROM #TaxDetails
	DROP TABLE #TaxDetails
END
GO

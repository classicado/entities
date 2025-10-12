USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetTaxRequestRecord]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE  PROCEDURE [dbo].[GetTaxRequestRecord]
(
	@RequestID int
)
AS
BEGIN
	SET NOCOUNT ON;

	SELECT 
		   mdrs.Name SubsetStatus,
		   rt.RequestTaxID TaxID,
		   rt.RequestTaxID,
		   rd.RequestID,
		   ISNULL(rt.MasterTaxID,0) MasterTaxID,
		   rt.TaxClearanceCertificateExpiryDate,
		   rt.IncomeTaxStatusID,
		   rt.IncomeTaxNumber,
		   rt.VATStatusID,
		   rt.VATNumber,
		   rt.PAYEStatusID,
		   rt.PAYENumber,
		   rt.IsRegistered,
		   rt.LastValidationDate,
		   rt.NextValidationDate,
		   rt.IsActive,
		   rt.IsValidCertificate,
		   rt.ValidationResponse,
		   rt.IsNotify,
		   rt.CreatedUserID,
		   rt.CreatedDate,
		   rt.EditUserID,
		   rt.EditDate,
		   rt.IsVATVendor,
		   rt.TaxPinNumber,
		   ISNULL(rt.[SubmitDate], '1900/01/01') [SubmitDate],
		   IsNewTaxPayer
	FROM RequestTax rt WITH(NOLOCK)
	JOIN LinkRequestTax lrt WITH(NOLOCK) ON lrt.RequestTaxID = rt.RequestTaxID
	JOIN RequestDetail rd WITH(NOLOCK) ON rd.RequestDetailID = lrt.RequestDetailID
	JOIN MDRequestState mdrs WITH(NOLOCK) ON mdrs.RequestStateID = rd.RequestStateID
	WHERE rd.RequestID = @RequestID	
END
GO

USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetRequestTaxDetails]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Wickus Odendaal
-- Create date: 2015-06-23
-- Description:	Selects the details for the specified RequestTax
-- To Do: Add Mastertables in proc using a union statement
-- =============================================
CREATE PROCEDURE [dbo].[GetRequestTaxDetails]
	@RequestTaxID int
AS
BEGIN
	SET NOCOUNT ON;

	SELECT
		 A.[RequestTaxID]
		,A.[MasterTaxID]
		,A.[TaxClearanceExemptionReasonID]
		,A.[IncomeTaxNumber]
		,A.[VATNumber]
		,A.[PAYENumber]
		,A.[IsTaxClearanceExemption]
		,A.[IsRegistered]
		,A.[IsTaxDeclarationAccepted]
		,A.[LastValidationDate]
		,A.[NextValidationDate]
		,A.[TaxClearanceCertificateExpiryDate]
		,A.[TaxClearanceCertificateNumber]
		,A.[IsActive]
		,A.[CreatedUserID]
		,A.[CreatedDate]
		,A.[EditUserID]
		,A.[EditDate]
		,A.[IsValidCertificate]
		,A.[IsNotify]
	FROM
        [dbo].[RequestTax] A WITH(NOLOCK)
		INNER JOIN [dbo].[LinkRequestTax] B WITH(NOLOCK) ON B.[RequestTaxID] = A.[RequestTaxID]
		INNER JOIN [dbo].[RequestDetail] C WITH(NOLOCK) ON C.[RequestDetailID] = B.[RequestDetailID]
		INNER JOIN [dbo].[Request] D WITH(NOLOCK) ON D.[RequestID] = C.[RequestID] AND D.[RequestStateID] <> 5 --Closed
	WHERE
		A.[RequestTaxID] = @RequestTaxID;
END

GO

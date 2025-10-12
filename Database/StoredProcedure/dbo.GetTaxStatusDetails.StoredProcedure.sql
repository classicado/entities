USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetTaxStatusDetails]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE  PROCEDURE [dbo].[GetTaxStatusDetails]
	@RequestTaxStatusID int,
	@MasterTaxStatusID int
AS
BEGIN
	SET NOCOUNT ON;

	IF @RequestTaxStatusID <> 0
	BEGIN 
		SELECT
			[RequestTaxStatusID] AS TaxStatusID
			,[TaxClearanceCertificateExpiryDate]
			,[IsValidCertificate]
			,[ValidationResponse]
			,[IsNewTaxPayer]
		FROM
			[dbo].[RequestTaxStatus] WITH(NOLOCK)
		WHERE
			[RequestTaxStatusID] = @RequestTaxStatusID;
	END

	IF @RequestTaxStatusID = 0 AND @MasterTaxStatusID <>0
	BEGIN 
		SELECT
			[MasterTaxStatusID] AS TaxStatusID
			,[TaxClearanceCertificateExpiryDate]
			,[IsValidCertificate]
			,[ValidationResponse]
			,[IsNewTaxPayer]
		FROM
			[dbo].[MasterTaxStatus] WITH(NOLOCK)
		WHERE
			[MasterTaxStatusID] = @MasterTaxStatusID
			OPTION (RECOMPILE);
	END

END
GO

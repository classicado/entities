USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMasterTaxDetails]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects the details for the specified MasterTax
-- =============================================
CREATE PROCEDURE [dbo].[GetMasterTaxDetails] @MasterTaxID INT
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
        [MasterTaxID]
        ,[TaxClearanceExemptionReasonID]
		,[IncomeTaxStatusID]
        ,[IncomeTaxNumber]
		,[VATStatusID]
        ,[VATNumber]
		,[PAYEStatusID]
        ,[PAYENumber]
        ,[IsTaxClearanceExemption]
        ,[IsRegistered]
        ,[IsTaxDeclarationAccepted]
        ,[LastValidationDate]
        ,[NextValidationDate]
        ,[TaxClearanceCertificateExpiryDate]
        ,[TaxClearanceCertificateNumber]
        ,[IsActive]
        ,[CreatedUserID]
        ,[CreatedDate]
        ,[EditUserID]
        ,[EditDate]
		,[IsVATVendor]
		,[TaxPinNumber]
    FROM
        [dbo].[MasterTax] WITH (NOLOCK)
    WHERE
        [MasterTaxID] = @MasterTaxID;
END

GO

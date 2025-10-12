USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMasterTaxListSearch]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects a list of all MasterTax for the search criteria
-- =============================================
CREATE PROCEDURE [dbo].[GetMasterTaxListSearch]
    @SearchValue VARCHAR(500)
AS
BEGIN
    SET NOCOUNT ON;

    SET @SearchValue = ISNULL(@SearchValue, '');

    SELECT
        [MasterTaxID]
        ,[TaxClearanceExemptionReasonID]
        ,[IncomeTaxNumber]
        ,[VATNumber]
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
    FROM
        [dbo].[MasterTax] WITH (NOLOCK)
    WHERE
        ([IncomeTaxNumber] LIKE '%' + @SearchValue + '%'
         OR [PAYENumber] LIKE '%' + @SearchValue + '%'
         OR [VATNumber] LIKE '%' + @SearchValue + '%')
    ORDER BY
        [IncomeTaxNumber];
END

GO

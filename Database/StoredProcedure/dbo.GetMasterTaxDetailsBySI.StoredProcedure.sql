USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMasterTaxDetailsBySI]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Christo Steyn
-- Create date: 15 February 2016
-- Description:	Selects the MasterTax record for a given supplier
-- Usage:		EXEC [dbo].[GetMasterTaxDetailsBySI] 6
-- =============================================
CREATE PROCEDURE [dbo].[GetMasterTaxDetailsBySI]
	@MasterSupplierIdentificationID INT
AS
    BEGIN
        SET NOCOUNT ON;

        SELECT
			MT.[MasterTaxID],
			MT.[IsRegistered],
			MT.[IncomeTaxNumber],
			MT.[IncomeTaxStatusID],
			MT.[PAYENumber],
			MT.[PAYEStatusID],
			MT.[VATNumber],
			MT.[VATStatusID],
			MT.[TaxClearanceCertificateExpiryDate],
			MT.[IsValidCertificate],
			MT.[ValidationResponse],
			mt.NextValidationDate,
			mt.LastValidationDate,
			mt.EditDate,
			mt.EditUserID,
			mt.CreatedDate,
			mt.CreatedUserID,
			mt.[IsVATVendor],
			mt.TaxPinNumber
		FROM MasterTax MT WITH (NOLOCK)
		JOIN LinkMasterSupplierTax LMST WITH (NOLOCK) ON MT.MasterTaxID = LMST.MasterTaxID AND LMST.MasterSupplierID = @MasterSupplierIdentificationID
    END
GO

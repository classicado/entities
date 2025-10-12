USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetTaxDetailsByMasterID]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Dezi van Vuuren
-- Create date:
-- Description:	Get tax details by master id
-- USAGE exec [dbo].[GetTaxDetailsByMasterID] 3
-- =============================================
CREATE PROCEDURE [dbo].[GetTaxDetailsByMasterID]
(
	@MasterTaxID int
)
AS
BEGIN
	SET NOCOUNT ON;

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
		   mt.IsNotify,
		   mt.CreatedUserID,
		   mt.CreatedDate,
		   mt.EditUserID,
		   mt.EditDate,
		   mt.IsVATVendor
	FROM MasterTax mt WITH(NOLOCK)
	WHERE 
		mt.MasterTaxID = @MasterTaxID
END
GO

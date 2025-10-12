USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[LOGISGetSupplierTax]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

/* *****************************************************************************************************
	ABSTRACT:	Returns supplier tax information for use on the LOGIS system
	AUTHOR:		JF van der Wateren

	DATE:		06/04/2016
		

	HISTORY:
	
	Date		Name & Surname		Version		Change Details
	---------	---------------		--------	--------------------------------------
	06/04/2016	JF van der Wateren	1.0.0.0		Created
		
	******************************************************************************************************** */
CREATE PROCEDURE [dbo].[LOGISGetSupplierTax] 
@SupplierNumber VARCHAR(11)
AS
	SET NOCOUNT ON;
	SELECT		DISTINCT 
				ISNULL(REPLICATE('*', DATALENGTH([MasterTax].IncomeTaxNumber) - 4) + RIGHT([MasterTax].IncomeTaxNumber, 4),'') [IncomeTaxNumber],
				ISNULL([MasterTax].VATNumber,'') [VATNumber],
				ISNULL([MasterTax].PAYENumber,'') [PAYENumber],
				ISNULL([MasterTax].IsRegistered,'') [IsRegistered],
				ISNULL([MasterTax].IsTaxClearanceExemption,'') [IsTaxClearanceExemption],
				ISNULL([MasterTax].IsTaxDeclarationAccepted,'') [IsTaxDeclarationAccepted],
				ISNULL([MasterTax].LastValidationDate,'') [LastValidationDate],
				ISNULL([MasterTax].NextValidationDate,'') [NextValidationDate],
				ISNULL([MDTaxClearanceExemptionReason].Name,'') [ExemptionReason],
				ISNULL(CASE [MasterTax].IsActive WHEN 1 THEN 'Active' WHEN 0 THEN 'Inactive' END,'') [Status]
	FROM		[MasterSupplierIdentification] WITH (NOLOCK) 
	INNER JOIN	[LinkMasterSupplierTax] WITH (NOLOCK) ON [LinkMasterSupplierTax].MasterSupplierID = [MasterSupplierIdentification].MasterSupplierIdentificationID
	INNER JOIN	[MasterTax] WITH (NOLOCK) ON [MasterTax].MasterTaxID = [LinkMasterSupplierTax].MasterTaxID
	LEFT JOIN	[MDTaxClearanceExemptionReason] WITH (NOLOCK) ON [MDTaxClearanceExemptionReason].TaxClearanceExemptionReasonID = [MasterTax].TaxClearanceExemptionReasonID
	WHERE		[MasterSupplierIdentification].SupplierNumber = @SupplierNumber
GO

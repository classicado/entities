USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateLinkRequestSupplierTax]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Inserts or updates a LinkRequestSupplierTax
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateLinkRequestSupplierTax]
@RequestSupplierIdentificationID int,
@RequestTaxID int
AS
BEGIN
	SET NOCOUNT ON;

	--Check to insert
	IF NOT EXISTS(SELECT 1 FROM [LinkRequestSupplierTax] WITH(NOLOCK) WHERE [RequestSupplierIdentificationID] = @RequestSupplierIdentificationID AND [RequestTaxID] = @RequestTaxID)
	BEGIN
		INSERT INTO [dbo].[LinkRequestSupplierTax]
			([RequestSupplierIdentificationID]
			,[RequestTaxID])
		VALUES
			(@RequestSupplierIdentificationID
			,@RequestTaxID);
	END
END

GO

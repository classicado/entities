USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[SPTGetSupplierVAT]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Wickus Odendaal
-- Create date: 2015-10-26
-- Description:	Get Suppliers for linked user for support tool
-- Usage:		EXEC dbo.[SPTGetSupplierVAT] 'RAAA0000001'
-- =============================================
CREATE PROCEDURE [dbo].[SPTGetSupplierVAT]
    @SupplierNumber VARCHAR(11)
AS
BEGIN
    SET NOCOUNT ON;
	SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;

    DECLARE @SupplierIndicator VARCHAR(1);
    SET @SupplierIndicator = LEFT(@SupplierNumber, 1);
  
    IF (@SupplierIndicator) = 'R'
        BEGIN
            DECLARE @RequestSupplierIdentificationID INT;
			SET @RequestSupplierIdentificationID = (SELECT [RequestSupplierIdentificationID] FROM [dbo].[RequestSupplierIdentification] with(nolock) WHERE [SupplierRequestNumber] = @SupplierNumber);
		
            SELECT
                 H.[VATNumber]
                ,H.[IncomeTaxNumber]
                ,H.[PAYENumber]
            FROM
                [dbo].[LinkRequestSupplierTax] G
            INNER JOIN [dbo].[RequestTax] H ON H.[RequestTaxID] = G.[RequestTaxID]
            WHERE
                G.[RequestSupplierIdentificationID] = @RequestSupplierIdentificationID;
        END
    IF (@SupplierIndicator) = 'M'
        BEGIN
            DECLARE @MasterSupplierIdentificationID INT;
            SET @MasterSupplierIdentificationID = (SELECT [MasterSupplierIdentificationID] FROM [dbo].[MasterSupplierIdentification] with(nolock) WHERE [SupplierNumber] = @SupplierNumber);

            SELECT
                 H.[VATNumber]
                ,H.[IncomeTaxNumber]
                ,H.[PAYENumber]
            FROM
                [dbo].[LinkMasterSupplierTax] G WITH (NOLOCK)
            INNER JOIN [dbo].[MasterTax] H WITH (NOLOCK) ON H.[MasterTaxID] = G.[MasterTaxID]
            WHERE
                G.[MasterSupplierID] = @MasterSupplierIdentificationID
        END
END
GO

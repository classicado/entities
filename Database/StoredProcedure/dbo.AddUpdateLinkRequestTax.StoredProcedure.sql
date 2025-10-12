USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateLinkRequestTax]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Inserts or updates a LinkRequestTax
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateLinkRequestTax]
    @RequestDetailID INT
   ,@TaxID INT
AS
BEGIN
    SET NOCOUNT ON;

	--Check to insert
    IF NOT EXISTS (SELECT 1 FROM [dbo].[LinkRequestTax] WITH(NOLOCK) WHERE [RequestDetailID] = @RequestDetailID AND [RequestTaxID] = @TaxID)
        BEGIN
            INSERT INTO [dbo].[LinkRequestTax]
				([RequestDetailID]
				,[RequestTaxID])
            VALUES
				(@RequestDetailID
				,@TaxID);
        END
END

GO

USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetLinkRequestTaxDetails]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects the details for the specified LinkRequestTax
-- =============================================
CREATE PROCEDURE [dbo].[GetLinkRequestTaxDetails]
    @RequestDetailID INT
   ,@TaxID INT
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
        [RequestDetailID]
        ,[RequestTaxID] TaxID
    FROM
        [dbo].[LinkRequestTax] WITH (NOLOCK)
    WHERE [RequestTaxID] = @TaxID
        --[RequestDetailID] = @RequestDetailID
        --AND 
END

GO

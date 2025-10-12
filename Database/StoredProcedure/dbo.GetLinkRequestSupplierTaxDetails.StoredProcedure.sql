USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetLinkRequestSupplierTaxDetails]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects the details for the specified LinkRequestSupplierTax
-- =============================================
CREATE PROCEDURE [dbo].[GetLinkRequestSupplierTaxDetails]
    @RequestSupplierIdentificationID INT
   ,@RequestTaxID INT
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
        [RequestSupplierIdentificationID]
        ,[RequestTaxID]
    FROM
        [dbo].[LinkRequestSupplierTax] WITH (NOLOCK)
    WHERE
        [RequestSupplierIdentificationID] = @RequestSupplierIdentificationID
        AND [RequestTaxID] = @RequestTaxID;
END


GO

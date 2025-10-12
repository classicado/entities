USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDTaxClearanceExemptionReasonDetails]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects the details for the specified MDTaxClearanceExemptionReason
-- =============================================
CREATE PROCEDURE [dbo].[GetMDTaxClearanceExemptionReasonDetails]
    @TaxClearanceExemptionReasonID INT
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
        [TaxClearanceExemptionReasonID]
        ,[Name]
        ,[Code]
        ,[IsActive]
    FROM
        [dbo].[MDTaxClearanceExemptionReason] WITH (NOLOCK)
    WHERE
        [TaxClearanceExemptionReasonID] = @TaxClearanceExemptionReasonID
	ORDER BY [Name];
END

GO

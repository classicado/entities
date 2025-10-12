USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDTaxComplianceStatusDetails]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects the details for the specified MDTaxComplianceStatus
-- =============================================
CREATE PROCEDURE [dbo].[GetMDTaxComplianceStatusDetails]
    @TaxComplianceStatusID INT
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
         [TaxComplianceStatusID]
        ,[Name]
        ,[Code]
        ,[IsActive]
        ,[EffectiveDate]
    FROM
        [dbo].[MDTaxComplianceStatus] WITH(NOLOCK)
    WHERE
        [TaxComplianceStatusID] = @TaxComplianceStatusID;
END

GO

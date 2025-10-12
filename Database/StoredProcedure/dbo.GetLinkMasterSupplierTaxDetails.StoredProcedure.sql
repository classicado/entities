USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetLinkMasterSupplierTaxDetails]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects the details for the specified LinkMasterSupplierTax
-- =============================================
CREATE PROCEDURE [dbo].[GetLinkMasterSupplierTaxDetails]
    @MasterTaxID INT
   ,@MasterSupplierID INT
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
        [MasterTaxID]
        ,[MasterSupplierID]
    FROM
        [dbo].[LinkMasterSupplierTax] WITH ( NOLOCK )
    WHERE
        [MasterTaxID] = @MasterTaxID AND
        [MasterSupplierID] = @MasterSupplierID;
END

GO

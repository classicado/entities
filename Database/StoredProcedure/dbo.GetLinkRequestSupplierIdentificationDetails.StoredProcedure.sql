USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetLinkRequestSupplierIdentificationDetails]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects the details for the specified LinkRequestSupplierIdentification
-- =============================================
CREATE PROCEDURE [dbo].[GetLinkRequestSupplierIdentificationDetails]
    @RequestDetailID INT = 0
   ,@RequestSupplierDetailID INT = 0
AS
    BEGIN
        SET NOCOUNT ON;

        SELECT
            [RequestDetailID]
           ,[RequestSupplierDetailID]
        FROM
            [dbo].[LinkRequestSupplierIdentification] WITH ( NOLOCK )
        WHERE
            ((@RequestDetailID <> 0 AND [RequestDetailID] = @RequestDetailID) OR
            (@RequestDetailID = 0 AND [RequestSupplierDetailID] = @RequestSupplierDetailID));
    END

GO

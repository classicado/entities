USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetLinkRequestSupplierDetails]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects the details for the specified LinkRequestSupplier
-- =============================================
CREATE PROCEDURE [dbo].[GetLinkRequestSupplierDetails]
     @RequestID INT = 0
    ,@RequestSupplierIdentificationID INT = 0
AS
    BEGIN
        SET NOCOUNT ON;

        SELECT
            [RequestID]
           ,[RequestSupplierIdentificationID]
        FROM
            [dbo].[LinkRequestSupplier] WITH (NOLOCK)
        WHERE
            ((@RequestID <> 0 AND [RequestID] = @RequestID) OR
            (@RequestID = 0 AND [RequestSupplierIdentificationID] = @RequestSupplierIdentificationID));
    END

GO

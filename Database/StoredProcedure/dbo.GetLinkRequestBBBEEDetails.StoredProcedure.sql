USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetLinkRequestBBBEEDetails]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects the details for the specified LinkRequestBBBEE
-- =============================================
CREATE PROCEDURE [dbo].[GetLinkRequestBBBEEDetails]
    @RequestDetailID INT
   ,@RequestBBBEEID INT
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
        [RequestDetailID]
        ,[RequestBBBEEID]
    FROM
        [dbo].[LinkRequestBBBEE] WITH ( NOLOCK )
    WHERE
        [RequestDetailID] = @RequestDetailID AND
        [RequestBBBEEID] = @RequestBBBEEID;
END

GO

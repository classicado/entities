USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetLinkRequestAddressDetails]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects the details for the specified LinkRequestAddress
-- =============================================
CREATE PROCEDURE [dbo].[GetLinkRequestAddressDetails]
    @RequestAddressID INT
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
        [RequestDetailID]
        ,[RequestAddressID]
    FROM
        [dbo].[LinkRequestAddress] WITH ( NOLOCK )
    WHERE
        [RequestAddressID] = @RequestAddressID;
END

GO

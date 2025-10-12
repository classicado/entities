USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateLinkRequestSupplierBBBEEDetails]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Inserts or updates a LinkRequestSupplierBBBEEDetails
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateLinkRequestSupplierBBBEEDetails]
(
    @RequestSupplierIdentificationID int,
    @RequestBBBEEDetailsID int    
)
AS
BEGIN
	SET NOCOUNT ON;

--Check to insert
IF NOT EXISTS (SELECT 1 FROM [LinkRequestSupplierBBBEEDetails] WITH(NOLOCK) WHERE [RequestSupplierIdentificationID] = @RequestSupplierIdentificationID AND [RequestBBBEEDetailsID] = @RequestBBBEEDetailsID)
BEGIN

INSERT INTO [dbo].[LinkRequestSupplierBBBEEDetails]
(
    [RequestSupplierIdentificationID],
    [RequestBBBEEDetailsID]
    
)
VALUES
(
    @RequestSupplierIdentificationID,
    @RequestBBBEEDetailsID
    
)

END
END
GO

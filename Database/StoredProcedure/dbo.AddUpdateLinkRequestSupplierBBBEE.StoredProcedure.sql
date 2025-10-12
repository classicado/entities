USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateLinkRequestSupplierBBBEE]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Inserts or updates a LinkRequestSupplierBBBEE
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateLinkRequestSupplierBBBEE]
(
@RequestBBBEEID int,
@RequestSupplierIdentificationID int
)
AS
BEGIN
	SET NOCOUNT ON;

--Check to insert
IF NOT EXISTS(SELECT 1 FROM [LinkRequestSupplierBBBEE] WITH(NOLOCK) WHERE RequestSupplierIdentificationID = @RequestSupplierIdentificationID AND RequestBBBEEID = @RequestBBBEEID)
BEGIN

INSERT INTO [dbo].[LinkRequestSupplierBBBEE]
(
    [RequestBBBEEID],
    [RequestSupplierIdentificationID]
    
)
VALUES
(
    @RequestBBBEEID,
    @RequestSupplierIdentificationID
    
)

END
END

GO

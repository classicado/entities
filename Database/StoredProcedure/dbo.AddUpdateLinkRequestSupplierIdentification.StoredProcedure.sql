USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateLinkRequestSupplierIdentification]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Inserts or updates a LinkRequestSupplierIdentification
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateLinkRequestSupplierIdentification]
(
@RequestDetailID int,
@RequestSupplierDetailID int
)
AS
BEGIN
	SET NOCOUNT ON;

--Check to insert
IF NOT EXISTS (SELECT 1 FROM [LinkRequestSupplierIdentification] WITH(NOLOCK) WHERE [RequestDetailID] = @RequestDetailID AND [RequestSupplierDetailID] = @RequestSupplierDetailID)
BEGIN

INSERT INTO [dbo].[LinkRequestSupplierIdentification]
(
    [RequestDetailID],
    [RequestSupplierDetailID]
    
)
VALUES
(
    @RequestDetailID,
    @RequestSupplierDetailID
    
)

END
END

GO

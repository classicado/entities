USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateLinkRequestBBBEE]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Inserts or updates a LinkRequestBBBEE
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateLinkRequestBBBEE]
(
@RequestDetailID int,
@RequestBBBEEID int
)
AS
BEGIN
	SET NOCOUNT ON;

--Check to insert
IF NOT EXISTS(SELECT 1 FROM [LinkRequestBBBEE] WITH(NOLOCK) WHERE RequestDetailID = @RequestDetailID AND RequestBBBEEID = @RequestBBBEEID)
BEGIN

INSERT INTO [dbo].[LinkRequestBBBEE]
(
    [RequestDetailID],
    [RequestBBBEEID]
    
)
VALUES
(
    @RequestDetailID,
    @RequestBBBEEID
    
)

END
END

GO

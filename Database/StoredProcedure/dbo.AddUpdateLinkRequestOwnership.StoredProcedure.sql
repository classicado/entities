USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateLinkRequestOwnership]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Inserts or updates a LinkRequestOwnership
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateLinkRequestOwnership]
(
@RequestDetailID int,
@RequestOwnershipID int
)
AS
BEGIN
	SET NOCOUNT ON;

--Check to insert
IF NOT EXISTS(SELECT 1 FROM [LinkRequestOwnership] WITH(NOLOCK) WHERE RequestDetailID = @RequestDetailID AND RequestOwnershipID = @RequestOwnershipID)
BEGIN

INSERT INTO [dbo].[LinkRequestOwnership]
(
    [RequestDetailID],
    [RequestOwnershipID]
    
)
VALUES
(
    @RequestDetailID,
    @RequestOwnershipID
    
)

END
END

GO

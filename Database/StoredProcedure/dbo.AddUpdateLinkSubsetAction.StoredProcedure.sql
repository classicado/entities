USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateLinkSubsetAction]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Inserts or updates a LinkSubsetAction
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateLinkSubsetAction]
(
@RequestSubsetID int,
@RequestActionID int
)
AS
BEGIN
	SET NOCOUNT ON;

--Check to insert
IF NOT EXISTS(SELECT 1 FROM [LinkSubsetAction] WITH(NOLOCK) WHERE RequestSubsetID = @RequestSubsetID AND RequestActionID = @RequestActionID)
BEGIN

INSERT INTO [dbo].[LinkSubsetAction]
(
    [RequestSubsetID],
    [RequestActionID]
    
)
VALUES
(
    @RequestSubsetID,
    @RequestActionID
    
)

END
END

GO

USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateLinkRequestContact]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Inserts or updates a LinkRequestContact
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateLinkRequestContact]
(
@RequestDetailID int,
@RequestContactID int
)
AS
BEGIN
	SET NOCOUNT ON;

--Check to insert
IF NOT EXISTS(SELECT 1 FROM [LinkRequestContact] WITH(NOLOCK) WHERE RequestDetailID = @RequestDetailID AND RequestContactID = @RequestContactID)
BEGIN

INSERT INTO [dbo].[LinkRequestContact]
(
    [RequestDetailID],
    [RequestContactID]
    
)
VALUES
(
    @RequestDetailID,
    @RequestContactID
    
)

END
END

GO

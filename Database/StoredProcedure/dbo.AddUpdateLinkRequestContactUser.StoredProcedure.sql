USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateLinkRequestContactUser]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Inserts or updates a LinkRequestContactUser
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateLinkRequestContactUser]
(
@RequestContactID int,
@UserID int
)
AS
BEGIN
	SET NOCOUNT ON;

--Check to insert
IF NOT EXISTS(SELECT 1 FROM [LinkRequestContactUser] WITH(NOLOCK) WHERE UserID = @UserID AND RequestContactID = @RequestContactID)
BEGIN

INSERT INTO [dbo].[LinkRequestContactUser]
(
    [RequestContactID],
    [UserID]
    
)
VALUES
(
    @RequestContactID,
    @UserID
    
)

END
END

GO

USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateLinkRoleViewActions]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Inserts or updates a LinkRoleViewActions
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateLinkRoleViewActions]
(
@LinkRoleViewActionID int,
@RoleID int,
@LinkViewActionID int,
@LinkRoleViewActionIDOut int Output
)
AS
BEGIN
	SET NOCOUNT ON;

--Check to insert
IF(@LinkRoleViewActionID = 0)
BEGIN

INSERT INTO [dbo].[LinkRoleViewActions]
(
    [RoleID],
    [LinkViewActionID]
    
)
VALUES
(
    @RoleID,
    @LinkViewActionID
    
)

SET @LinkRoleViewActionIDOut = SCOPE_IDENTITY()

END
ELSE
BEGIN

UPDATE [dbo].[LinkRoleViewActions]
SET
    [RoleID] = @RoleID,
    [LinkViewActionID] = @LinkViewActionID
    
WHERE
    LinkRoleViewActionID = @LinkRoleViewActionID

SET @LinkRoleViewActionIDOut = @LinkRoleViewActionID
END
END

GO

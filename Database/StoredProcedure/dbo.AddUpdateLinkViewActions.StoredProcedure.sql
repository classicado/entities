USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateLinkViewActions]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Inserts or updates a LinkViewActions
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateLinkViewActions]
(
@LinkViewActionID int,
@SystemViewID int,
@SystemActionID int,
@LinkViewActionIDOut int Output
)
AS
BEGIN
	SET NOCOUNT ON;

--Check to insert
IF(@LinkViewActionID = 0)
BEGIN

INSERT INTO [dbo].[LinkViewActions]
(
    [SystemViewID],
    [SystemActionID]
    
)
VALUES
(
    @SystemViewID,
    @SystemActionID
    
)

SET @LinkViewActionIDOut = SCOPE_IDENTITY()

END
ELSE
BEGIN

UPDATE [dbo].[LinkViewActions]
SET
    [SystemViewID] = @SystemViewID,
    [SystemActionID] = @SystemActionID
    
WHERE
    LinkViewActionID = @LinkViewActionID

SET @LinkViewActionIDOut = @LinkViewActionID
END
END

GO

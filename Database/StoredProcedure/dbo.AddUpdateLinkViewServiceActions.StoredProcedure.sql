USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateLinkViewServiceActions]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Inserts or updates a LinkViewServiceActions
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateLinkViewServiceActions]
(
@LinkViewServiceActionID int,
@ServiceControllerActionID int,
@SystemViewID int,
@LinkViewServiceActionIDOut int Output
)
AS
BEGIN
	SET NOCOUNT ON;

--Check to insert
IF(@LinkViewServiceActionID = 0)
BEGIN

INSERT INTO [dbo].[LinkViewServiceActions]
(
    [ServiceControllerActionID],
    [SystemViewID]
    
)
VALUES
(
    @ServiceControllerActionID,
    @SystemViewID
    
)

SET @LinkViewServiceActionIDOut = SCOPE_IDENTITY()

END
ELSE
BEGIN

UPDATE [dbo].[LinkViewServiceActions]
SET
    [ServiceControllerActionID] = @ServiceControllerActionID,
    [SystemViewID] = @SystemViewID
    
WHERE
    LinkViewServiceActionID = @LinkViewServiceActionID

SET @LinkViewServiceActionIDOut = @LinkViewServiceActionID
END
END

GO

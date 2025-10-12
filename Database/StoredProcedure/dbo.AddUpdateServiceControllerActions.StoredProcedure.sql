USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateServiceControllerActions]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Inserts or updates a ServiceControllerActions
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateServiceControllerActions]
(
@ServiceControllerActionID int,
@SystemActionID int,
@ServiceActionID int,
@ServiceControllerID int,
@ServiceControllerActionIDOut int Output
)
AS
BEGIN
	SET NOCOUNT ON;

--Check to insert
IF(@ServiceControllerActionID = 0)
BEGIN

INSERT INTO [dbo].[ServiceControllerActions]
(
    [SystemActionID],
    [ServiceActionID],
    [ServiceControllerID]
    
)
VALUES
(
    @SystemActionID,
    @ServiceActionID,
    @ServiceControllerID
    
)

SET @ServiceControllerActionIDOut = SCOPE_IDENTITY()

END
ELSE
BEGIN

UPDATE [dbo].[ServiceControllerActions]
SET
    [SystemActionID] = @SystemActionID,
    [ServiceActionID] = @ServiceActionID,
    [ServiceControllerID] = @ServiceControllerID
    
WHERE
    ServiceControllerActionID = @ServiceControllerActionID

SET @ServiceControllerActionIDOut = @ServiceControllerActionID
END
END

GO

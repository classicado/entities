USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[CreatePermissionsAndAssignToUserRole]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[CreatePermissionsAndAssignToUserRole]
    @UserRoleEventCode VARCHAR(500),
    @SystemActionEventCode VARCHAR(500),
    @SystemViewEventCode VARCHAR(500),
    @ControllerName VARCHAR(500),
    @ActionName VARCHAR(500)
AS
BEGIN
    SET NOCOUNT ON;
    
    DECLARE @RoleID INT;
    DECLARE @ServiceControllerID INT;
    DECLARE @ServiceActionID INT;
    DECLARE @SystemActionID INT;
    DECLARE @SystemViewID INT;
    DECLARE @LinkViewActionID INT;
    DECLARE @ServiceControllerActionID INT;
    DECLARE @LinkViewServiceActionID INT;
    DECLARE @LinkRoleViewActionID INT;
    
    -- 1. Get RoleID based on UserRoleEventCode
    SELECT @RoleID = RoleID 
    FROM UserRole 
    WHERE EventCode = @UserRoleEventCode;
    
    IF @RoleID IS NULL
    BEGIN
        RAISERROR ('UserRole with specified EventCode does not exist', 16, 1);
        RETURN;
    END

    -- 2. Get SystemActionID based on SystemActionEventCode
    SELECT @SystemActionID = SystemActionID 
    FROM SystemActions 
    WHERE EventCode = @SystemActionEventCode;
    
    IF @SystemActionID IS NULL
    BEGIN
        RAISERROR ('SystemAction with specified EventCode does not exist', 16, 1);
        RETURN;
    END

    -- 3. Get SystemViewID based on SystemViewEventCode
    SELECT @SystemViewID = SystemViewID 
    FROM SystemViews 
    WHERE EventCode = @SystemViewEventCode;
    
    IF @SystemViewID IS NULL
    BEGIN
        RAISERROR ('SystemView with specified EventCode does not exist', 16, 1);
        RETURN;
    END

    -- 4. Insert or get ServiceControllerID
    IF NOT EXISTS (SELECT 1 FROM ServiceControllers WHERE ControllerName = @ControllerName)
    BEGIN
        INSERT INTO ServiceControllers (ControllerName)
        VALUES (@ControllerName);
    END
    SELECT @ServiceControllerID = ServiceControllerID FROM ServiceControllers WHERE ControllerName = @ControllerName;
    
    -- 5. Insert or get ServiceActionID
    IF NOT EXISTS (SELECT 1 FROM ServiceActions WHERE ActionName = @ActionName)
    BEGIN
        INSERT INTO ServiceActions (ActionName)
        VALUES (@ActionName);
    END
    SELECT @ServiceActionID = ServiceActionID FROM ServiceActions WHERE ActionName = @ActionName;

    -- 6. Insert or get ServiceControllerActionID
    IF NOT EXISTS (SELECT 1 FROM ServiceControllerActions 
                   WHERE ServiceActionID = @ServiceActionID 
                   AND ServiceControllerID = @ServiceControllerID 
                   AND SystemActionID = @SystemActionID)
    BEGIN
        INSERT INTO ServiceControllerActions (SystemActionID, ServiceActionID, ServiceControllerID)
        VALUES (@SystemActionID, @ServiceActionID, @ServiceControllerID);
    END
    SELECT @ServiceControllerActionID = ServiceControllerActionID 
    FROM ServiceControllerActions 
    WHERE ServiceActionID = @ServiceActionID 
      AND ServiceControllerID = @ServiceControllerID 
      AND SystemActionID = @SystemActionID;
    
    -- 7. Insert or get LinkViewActionID
    IF NOT EXISTS (SELECT 1 FROM LinkViewActions 
                   WHERE SystemViewID = @SystemViewID 
                   AND SystemActionID = @SystemActionID)
    BEGIN
        INSERT INTO LinkViewActions (SystemViewID, SystemActionID)
        VALUES (@SystemViewID, @SystemActionID);
    END
    SELECT @LinkViewActionID = LinkViewActionID FROM LinkViewActions 
    WHERE SystemViewID = @SystemViewID AND SystemActionID = @SystemActionID;
    
    -- 8. Insert or get LinkViewServiceActionID
    IF NOT EXISTS (SELECT 1 FROM LinkViewServiceActions 
                   WHERE 
				   ServiceControllerActionID = @ServiceControllerActionID 
                   AND SystemViewID = @SystemViewID)
    BEGIN
        INSERT INTO LinkViewServiceActions ( ServiceControllerActionID, SystemViewID)
        VALUES ( @ServiceControllerActionID, @SystemViewID);
    END
    SELECT @LinkViewServiceActionID = LinkViewServiceActionID 
    FROM LinkViewServiceActions 
    WHERE ServiceControllerActionID = @ServiceControllerActionID 
      AND SystemViewID = @SystemViewID;
    
    -- 9. Insert or get LinkRoleViewActionID to assign to Role
    IF NOT EXISTS (SELECT 1 FROM LinkRoleViewActions 
                   WHERE RoleID = @RoleID 
                   AND LinkViewActionID = @LinkViewActionID)
    BEGIN
        INSERT INTO LinkRoleViewActions (RoleID, LinkViewActionID)
        VALUES (@RoleID, @LinkViewActionID);
    END
    SELECT @LinkRoleViewActionID = LinkRoleViewActionID 
    FROM LinkRoleViewActions 
    WHERE RoleID = @RoleID AND LinkViewActionID = @LinkViewActionID;

    SET NOCOUNT OFF;
END;
GO

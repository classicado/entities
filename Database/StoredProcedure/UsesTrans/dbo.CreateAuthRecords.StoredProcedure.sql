USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[CreateAuthRecords]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Riaan Marx
-- Create date: 2015-07-14
-- Description:	Create Authentication for AIP and MCV appliaction
-- Usage:		EXEC dbo.[CreateAuthRecords] 'r.marx@avanade.com','Supplier Main','User','Search','View','User List'
-- =============================================
CREATE PROCEDURE [dbo].[CreateAuthRecords]
    @Username VARCHAR(500)
   ,@UserRole VARCHAR(500)
   ,@ControllerName VARCHAR(500)
   ,@ServiceActionName VARCHAR(500)
   ,@SystemActionName VARCHAR(500)
   ,@SystemViewName VARCHAR(500)
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @RC INT
				,@UserID INT
				,@RoleID INT
				,@ServiceControllerID INT
				,@ServiceActionID INT
				,@SystemActionID INT
				,@SystemViewID INT
				,@ServiceControllerActionsID INT
				,@LinkViewActionID INT
				,@ErrorMessage NVARCHAR(4000)
				,@ErrorSeverity INT
				,@ErrorState INT

	BEGIN TRY
		BEGIN TRANSACTION;

		-- Get User ID --
		SELECT
            @UserID = [UserID]
        FROM
            [dbo].[ContactDetails] WITH (NOLOCK)
        WHERE
            [Email] = @Username;

		-- Get User Role --
        SELECT
            @RoleID = [RoleID]
        FROM
            [dbo].[UserRole] WITH(NOLOCK)
        WHERE
            [Name] = @UserRole;

		-- Get Service Controller ID --
        SELECT
            @ServiceControllerID = [ServiceControllerID]
        FROM
            [dbo].[ServiceControllers] WITH(NOLOCK)
        WHERE
            [ControllerName] = @ControllerName;

		--Get Service Action ID --
        SELECT
            @ServiceActionID = [ServiceActionID]
        FROM
            [dbo].[ServiceActions] WITH(NOLOCK)
        WHERE
            [ActionName] = @ServiceActionName;

		-- Get System Action ID --
        SELECT
            @SystemActionID = SystemActionID
        FROM
            [dbo].[SystemActions] WITH(NOLOCK)
        WHERE
            [Name] = @SystemActionName;

		-- Get System View ID --
        SELECT
            @SystemViewID = [SystemViewID]
        FROM
            [dbo].[SystemViews] WITH(NOLOCK)
        WHERE
            [Name] = @SystemViewName;

		--if the user is not linked to the role
        IF NOT EXISTS (SELECT
                            1
                        FROM
                            [dbo].[LinkUserRole] WITH(NOLOCK)
                        WHERE
                            [RoleID] = @RoleID
                            AND [UserID] = @UserID)
            BEGIN
                INSERT INTO [dbo].[LinkUserRole]
					([UserID], [RoleID])
                VALUES
					(@UserID, @RoleID);
            END

        IF NOT EXISTS (SELECT
                            1
                        FROM
                            [dbo].[LinkViewActions] WITH(NOLOCK)
                        WHERE
                            [SystemActionID] = @SystemActionID
                            AND [SystemViewID] = @SystemViewID)
            BEGIN
                INSERT  INTO [dbo].LinkViewActions
					(SystemActionID, SystemViewID)
                VALUES
					(@SystemActionID, @SystemViewID);
            END

        IF NOT EXISTS (SELECT
                            1
                        FROM
                            [dbo].[ServiceControllerActions] WITH(NOLOCK)
                        WHERE
                            [SystemActionID] = @SystemActionID
                            AND [ServiceActionID] = @ServiceActionID
                            AND [ServiceControllerID] = @ServiceControllerID )
            BEGIN
                INSERT INTO [dbo].ServiceControllerActions
					([SystemActionID]
					,[ServiceActionID]
					,[ServiceControllerID])
                VALUES
					(@SystemActionID
					,@ServiceActionID
					,@ServiceControllerID);
            END

        SELECT
            @ServiceControllerActionsID = [ServiceControllerActionID]
        FROM
            [dbo].[ServiceControllerActions] WITH(NOLOCK)
        WHERE
            [SystemActionID] = @SystemActionID
            AND [ServiceActionID] = @ServiceActionID
            AND [ServiceControllerID] = @ServiceControllerID;

        IF NOT EXISTS (SELECT
                            1
                        FROM
                            [dbo].[LinkViewServiceActions] WITH(NOLOCK)
                        WHERE
                            [ServiceControllerActionID] = @ServiceControllerActionsID
                            AND [SystemViewID] = @SystemViewID)
            BEGIN
                INSERT INTO [dbo].[LinkViewServiceActions]
					([ServiceControllerActionID]
					,[SystemViewID])
                VALUES
					(@ServiceControllerActionsID
					,@SystemViewID);
            END

        SELECT
            @LinkViewActionID = [LinkViewActionID]
        FROM
            [dbo].[LinkViewActions] WITH(NOLOCK)
        WHERE
            [SystemViewID] = @SystemViewID
            AND [SystemActionID] = @SystemActionID;

        IF NOT EXISTS (SELECT
                            1
                       FROM
                            [dbo].[LinkRoleViewActions] WITH(NOLOCK)
                       WHERE
                            [RoleID] = @RoleID
                            AND [LinkViewActionID] = @LinkViewActionID)
            BEGIN
                INSERT  INTO [dbo].[LinkRoleViewActions]
					([RoleID]
					,[LinkViewActionID])
                VALUES
					(@RoleID
					,@LinkViewActionID);
            END

		COMMIT TRANSACTION;
	END TRY	
	BEGIN CATCH
		ROLLBACK TRANSACTION;
			
		SET @ErrorMessage = ERROR_MESSAGE();
		SET @ErrorSeverity = ERROR_SEVERITY();
		SET @ErrorState = ERROR_STATE();

		RAISERROR (@ErrorMessage,
				   @ErrorSeverity,
				   @ErrorState);
		RETURN;
	END CATCH
END

GO

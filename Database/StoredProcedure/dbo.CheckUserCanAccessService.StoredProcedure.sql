USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[CheckUserCanAccessService]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[CheckUserCanAccessService]
    (
     @UserID INT
    ,@ControllerName VARCHAR(500)
    ,@ActionName VARCHAR(500)
    ,@CanAccess BIT OUTPUT
    )
AS
BEGIN
    SET NOCOUNT ON;
	SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;
    SET @CanAccess = 0
	declare @userHAssSupportRole bit = 0

	--Check user has support role
	IF exists (SELECT 1 FROM [user] u 
	INNER JOIN LinkUserRole LR on LR.UserID = u.UserID
	INNER JOIN UserRole UR ON UR.RoleID = LR.RoleID
	AND   (
     UR.EventCode = 'ROLE_SUPPORT'  OR 
			-- UR.EventCode = 'RESTRICTION_CREATOR' OR 
			-- UR.EventCode = 'RESTRICTION_AUTHORISER' OR 
			-- UR.EventCode = 'RESTRICTION_ESCALATOR' OR
			-- UR.EventCode = 'QUESTIONNAIRE_CREATOR' OR 
			-- UR.EventCode = 'QUESTIONNAIRE_AUTHORISER' OR
	 UR.EventCode = 'OOS_REPORTING_USER'
      ) 
	WHERE u.UserID = @UserID)

	BEGIN
		set @userHAssSupportRole = 1
	END

    IF EXISTS ( 
				SELECT
                    top 1 1
                FROM
                    [dbo].[ServiceControllerActions] SCA WITH(NOLOCK)
                INNER JOIN [dbo].[ServiceActions] SAC WITH(NOLOCK) ON SAC.ServiceActionID = SCA.ServiceActionID AND SAC.ActionName = @ActionName
                INNER JOIN [dbo].[ServiceControllers] SC WITH(NOLOCK) ON SC.ServiceControllerID = SCA.ServiceControllerID AND SC.ControllerName = @ControllerName
                INNER JOIN [dbo].[SystemActions] SA WITH(NOLOCK) ON SA.SystemActionID = SCA.SystemActionID
                INNER JOIN [dbo].[LinkViewServiceActions] LVSA WITH(NOLOCK) ON LVSA.ServiceControllerActionID = SCA.ServiceControllerActionID
                INNER JOIN [dbo].[LinkViewActions] LVA WITH(NOLOCK) ON LVA.SystemViewID = LVSA.SystemViewID
                                                    AND LVA.SystemActionID = SA.SystemActionID
                INNER JOIN [dbo].[LinkRoleViewActions] LRVA WITH(NOLOCK) ON LRVA.LinkViewActionID = LVA.LinkViewActionID
                INNER JOIN [dbo].[UserRole] UR WITH(NOLOCK) ON UR.RoleID = LRVA.RoleID

                INNER JOIN [dbo].[LinkUserRole] LUR WITH(NOLOCK) ON LUR.RoleID = UR.RoleID 
                INNER JOIN [User] U ON U.UserID = LUR.UserID  				

				where U.UserID = @UserID 
				union
				SELECT
                    top 1 1
                FROM
                    [dbo].[ServiceControllerActions] SCA WITH(NOLOCK)
                INNER JOIN [dbo].[ServiceActions] SAC WITH(NOLOCK) ON SAC.ServiceActionID = SCA.ServiceActionID  AND SAC.ActionName = @ActionName
                INNER JOIN [dbo].[ServiceControllers] SC WITH(NOLOCK) ON SC.ServiceControllerID = SCA.ServiceControllerID  AND SC.ControllerName = @ControllerName
                INNER JOIN [dbo].[SystemActions] SA WITH(NOLOCK) ON SA.SystemActionID = SCA.SystemActionID
                INNER JOIN [dbo].[LinkViewServiceActions] LVSA WITH(NOLOCK) ON LVSA.ServiceControllerActionID = SCA.ServiceControllerActionID
                INNER JOIN [dbo].[LinkViewActions] LVA WITH(NOLOCK) ON LVA.SystemViewID = LVSA.SystemViewID
                                                    AND LVA.SystemActionID = SA.SystemActionID
                INNER JOIN [dbo].[LinkRoleViewActions] LRVA WITH(NOLOCK) ON LRVA.LinkViewActionID = LVA.LinkViewActionID
                INNER JOIN [dbo].[UserRole] UR WITH(NOLOCK) ON UR.RoleID = LRVA.RoleID

                INNER JOIN [dbo].[LinkUserRole] LUR WITH(NOLOCK) ON LUR.RoleID = UR.RoleID 
                INNER JOIN [User] U ON U.UserID = LUR.UserID  
				WHERE  (@userHAssSupportRole = 1 AND SA.EventCode = 'ACTION_VIEW')

				)
        BEGIN
            SET @CanAccess = 1
        END
    ELSE
        BEGIN
            SET @CanAccess = 0
        END
END
GO

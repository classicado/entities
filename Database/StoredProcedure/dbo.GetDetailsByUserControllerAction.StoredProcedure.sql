USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetDetailsByUserControllerAction]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Dezi van Vuuren
-- Create date: 2015/04/29
-- Description:	Gets the link view action using the user, controller name and action name
-- =============================================
CREATE PROCEDURE [dbo].[GetDetailsByUserControllerAction]
    @UserID INT
   ,@ControllerName VARCHAR(500)
   ,@ActionName VARCHAR(500)
AS
    BEGIN
        SET NOCOUNT ON;

        SELECT
            LVA.[LinkViewActionID]
           ,LVA.[SystemActionID]
           ,LVA.[SystemViewID]
        FROM
            [dbo].[ServiceControllerActions] SCA WITH(NOLOCK)
        INNER JOIN ServiceActions SAC WITH(NOLOCK) ON SAC.ServiceActionID = SCA.ServiceActionID
        INNER JOIN ServiceControllers SC WITH(NOLOCK) ON SC.ServiceControllerID = SCA.ServiceControllerID
        INNER JOIN SystemActions SA WITH(NOLOCK) ON SA.SystemActionID = SCA.SystemActionID
        INNER JOIN LinkViewServiceActions LVSA WITH(NOLOCK) ON LVSA.ServiceControllerActionID = SCA.ServiceControllerActionID
        INNER JOIN LinkViewActions LVA WITH(NOLOCK) ON LVA.SystemViewID = LVSA.SystemViewID AND
                                          LVA.SystemActionID = SA.SystemActionID
        INNER JOIN LinkRoleViewActions LRVA WITH(NOLOCK) ON LRVA.LinkViewActionID = LVA.LinkViewActionID
        INNER JOIN UserRole UR WITH(NOLOCK) ON UR.RoleID = LRVA.RoleID
        INNER JOIN LinkUserRole LUR WITH(NOLOCK) ON LUR.RoleID = UR.RoleID
        INNER JOIN [User] U WITH(NOLOCK) ON U.UserID = LUR.UserID
        WHERE
            SAC.[ActionName] = @ActionName AND
            SC.[ControllerName] = @ControllerName AND
            U.[UserID] = @UserID
    END

GO

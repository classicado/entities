USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[CheckUserCanAccessServiceBySupplier]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

-- =============================================
-- Author:		Dezi van Vuuren
-- Create date: 2015/04/29
-- Description:	Checks if the user has access to the specified controller and action
-- =============================================
CREATE PROCEDURE [dbo].[CheckUserCanAccessServiceBySupplier]
    @UserID INT
   ,@ControllerName VARCHAR(500)
   ,@ActionName VARCHAR(500)
   ,@RequestSupplierIdentificationID INT
   ,@MasterSupplierIdentificationID INT
   ,@CanAccess BIT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;
	SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;
    SET @CanAccess = 0
	DECLARE @UserHasSupportRole bit = 0
	DECLARE @HasRole bit = 0

	--Check user has support role
	if exists (select 1 from [user] u 
	inner join LinkUserRole LR on LR.UserID = u.UserID
	inner join UserRole UR ON UR.RoleID = LR.RoleID
	and UR.EventCode = 'ROLE_SUPPORT'
	where u.UserID = @UserID)
	begin
		set @UserHasSupportRole = 1
	end;

	WITH RolesCTE (RoleID)
	AS
	(
		SELECT DISTINCT
            A.[RoleID]
        FROM
            [dbo].[LinkRequestSupplierUser] A WITH (NOLOCK)
        INNER JOIN [dbo].[RequestSupplierIdentification] B
            WITH (NOLOCK) ON B.[RequestSupplierIdentificationID] = A.[RequestSupplierIdentificationID] AND B.[RequestSupplierIdentificationID] = @RequestSupplierIdentificationID
        INNER JOIN [dbo].[LinkRequestSupplier] D WITH (NOLOCK) ON D.[RequestSupplierIdentificationID] = B.[RequestSupplierIdentificationID]
        INNER JOIN [dbo].[Request] E WITH (NOLOCK) ON E.[RequestID] = D.[RequestID]
        INNER JOIN [dbo].[MDRequestState] F WITH (NOLOCK) ON F.[RequestStateID] = E.[RequestStateID]
                                                AND F.[Name] <> 'Closed'
        WHERE
            A.UserID = @UserID
		UNION
		SELECT DISTINCT
            A1.[RoleID]
        FROM
            [dbo].LinkMasterSupplierUser A1 WITH (NOLOCK)
        INNER JOIN [dbo].[RequestSupplierIdentification] B1
            WITH (NOLOCK) ON B1.MasterSupplierIdentificationID = A1.[MasterSupplierIdentificationID] 
				AND B1.[MasterSupplierIdentificationID] = @MasterSupplierIdentificationID
        INNER JOIN [dbo].[LinkRequestSupplier] D1 WITH (NOLOCK) ON D1.[RequestSupplierIdentificationID] = B1.[RequestSupplierIdentificationID]
        INNER JOIN [dbo].[Request] E1 WITH (NOLOCK) ON E1.[RequestID] = D1.[RequestID]
        INNER JOIN [dbo].[MDRequestState] F1 WITH (NOLOCK) ON F1.[RequestStateID] = E1.[RequestStateID]
                                                AND F1.[Name] <> 'Closed'
        WHERE
            A1.UserID = @UserID
        UNION
        SELECT DISTINCT
            A2.RoleID
        FROM
            [dbo].[LinkMasterSupplierUser] A2 WITH (NOLOCK)
        INNER JOIN [dbo].[MasterSupplierIdentification] B2 WITH (NOLOCK) ON B2.[MasterSupplierIdentificationID] = A2.[MasterSupplierIdentificationID]
                                                AND B2.[MasterSupplierIdentificationID] = @MasterSupplierIdentificationID
        LEFT JOIN [dbo].[RequestSupplierIdentification] D2 WITH (NOLOCK) ON D2.[SupplierNumber] = B2.[SupplierNumber]
                                                AND D2.[SupplierNumber] IS NULL
        WHERE
            A2.UserID = @UserID
	)

	SELECT
        @HasRole=1
    FROM
        [dbo].[ServiceControllerActions] SCA WITH (NOLOCK)
    INNER JOIN [dbo].[ServiceActions] SAC WITH (NOLOCK) ON SAC.[ServiceActionID] = SCA.[ServiceActionID]
                                                AND SAC.[ActionName] = @ActionName
    INNER JOIN [dbo].[ServiceControllers] SC WITH (NOLOCK) ON SC.[ServiceControllerID] = SCA.[ServiceControllerID]
                                                AND SC.[ControllerName] = @ControllerName
    INNER JOIN [dbo].[SystemActions] SA WITH (NOLOCK) ON SA.[SystemActionID] = SCA.[SystemActionID]
    INNER JOIN [dbo].[LinkViewServiceActions] LVSA WITH (NOLOCK) ON LVSA.[ServiceControllerActionID] = SCA.[ServiceControllerActionID]
    INNER JOIN [dbo].[LinkViewActions] LVA WITH (NOLOCK) ON LVA.[SystemViewID] = LVSA.[SystemViewID]
                                                AND LVA.[SystemActionID] = SA.[SystemActionID]
    INNER JOIN [dbo].[LinkRoleViewActions] LRVA WITH (NOLOCK) ON LRVA.[LinkViewActionID] = LVA.[LinkViewActionID]
    INNER JOIN [dbo].[UserRole] UR WITH (NOLOCK) ON UR.[RoleID] = LRVA.[RoleID]

	INNER JOIN RolesCTE Roles on Roles.RoleID=ur.RoleID
	OPTION (OPTIMIZE FOR (@MasterSupplierIdentificationID UNKNOWN)) -- THIS IS TO HAVE THE EXECUTION PLAN CACHE NOT TO SNIFF THIS VAR (IT TENDS TO DO A SCAN IF THIS VARIABLE = 0) - TASK 4926

    IF EXISTS ( SELECT
                    1
                FROM
                    [dbo].[ServiceControllerActions] SCA1 WITH (NOLOCK)
                INNER JOIN [dbo].[ServiceActions] SAC1 WITH (NOLOCK) ON SAC1.[ServiceActionID] = SCA1.[ServiceActionID]
                                                            AND SAC1.[ActionName] = @ActionName
                INNER JOIN [dbo].[ServiceControllers] SC1 WITH (NOLOCK) ON SC1.[ServiceControllerID] = SCA1.[ServiceControllerID]
                                                            AND SC1.[ControllerName] = @ControllerName
                INNER JOIN [dbo].[SystemActions] SA1 WITH (NOLOCK) ON SA1.[SystemActionID] = SCA1.[SystemActionID]
                INNER JOIN [dbo].[LinkViewServiceActions] LVSA1 WITH (NOLOCK) ON LVSA1.[ServiceControllerActionID] = SCA1.[ServiceControllerActionID]
                INNER JOIN [dbo].[LinkViewActions] LVA1 WITH (NOLOCK) ON LVA1.[SystemViewID] = LVSA1.[SystemViewID]
                                                            AND LVA1.[SystemActionID] = SA1.[SystemActionID]
                INNER JOIN [dbo].[LinkRoleViewActions] LRVA1 WITH (NOLOCK) ON LRVA1.[LinkViewActionID] = LVA1.[LinkViewActionID]
                INNER JOIN [dbo].[UserRole] UR1 WITH (NOLOCK) ON UR1.[RoleID] = LRVA1.[RoleID]
                WHERE
                    (@HasRole=1) OR (@UserHasSupportRole = 1 AND SA1.EventCode = 'ACTION_VIEW') )
        BEGIN
            SET @CanAccess = 1;
        END
    ELSE
        BEGIN
            SET @CanAccess = 0;
        END
END

GO

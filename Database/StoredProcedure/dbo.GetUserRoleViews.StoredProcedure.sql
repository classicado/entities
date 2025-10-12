USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetUserRoleViews]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Dezi van Vuuren
-- Create date: 2015/04/29
-- Description:	Selects a list of view the user has access to
-- =============================================
CREATE PROCEDURE [dbo].[GetUserRoleViews]
(
	@UserID int
)
AS
BEGIN
	SET NOCOUNT ON;

    SELECT
		LVA.LinkViewActionID,
		UR.RoleID,
		UR.EventCode AS RoleEventCode,
		SV.SystemViewID,
		SV.EventCode AS SystemViewEventCode,
		SV.Name aS SystemViewName,
		SA.SystemActionID,
		SA.EventCode AS SystemActionEventCode,
		SA.Name AS SystemActionName
	FROM
		[USER] U WITH(NOLOCK)
		INNER JOIN LinkUserRole LUR WITH(NOLOCK)
			ON LUR.UserID = U.UserID
		INNER JOIN UserRole UR WITH(NOLOCK)
			ON UR.RoleID = LUR.RoleID
		INNER JOIN LinkRoleViewActions LRVA WITH(NOLOCK)
			ON LRVA.RoleID = UR.RoleID
		INNER JOIN LinkViewActions LVA WITH(NOLOCK)
			ON LVA.LinkViewActionID = LRVA.LinkViewActionID
		INNER JOIN SystemViews SV WITH(NOLOCK)
			ON SV.SystemViewID = LVA.SystemViewID
		INNER JOIN SystemActions SA WITH(NOLOCK)
			ON SA.SystemActionID = LVA.SystemActionID
	WHERE
		U.UserID = @UserID
END


GO

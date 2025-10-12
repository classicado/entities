USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetAllUserRoleDetailsByUserID]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Kgaugelo Ledwaba
-- Create date: 2016-04-11
-- Description:	Get all roles assigned to user
-- =============================================
CREATE PROCEDURE [dbo].[GetAllUserRoleDetailsByUserID] 
	@UserID int = null
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;

    -- Insert statements for procedure here
	SELECT R.RoleID
	,R.Name
	,R.[Description]
	,R.EventCode
	,UR.LinkUserRoleID
	,R.IsSupplierRole
	,R.IsOoSRole
	, CAST((CASE WHEN UR.LinkUserRoleID IS NULL THEN
		0
	ELSE 
		1 
	END) AS BIT) AS IsAssigned
	FROM UserRole R WITH(NOLOCK)
	LEFT JOIN (SELECT LUR.RoleID
	,LUR.LinkUserRoleID
	FROM LinkUserRole LUR WITH(NOLOCK)
	WHERE LUR.UserID = @UserID) UR
	ON UR.RoleID = R.RoleID 
	AND R.IsActive = 1
	ORDER BY R.Name
END


GO

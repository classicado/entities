USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetUserRoleList]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Dezi van Vuuren
-- Create date: 2015/04/29
-- Description:	Selects a list of view the user has access to
-- Usage:		EXEC [dbo].[GetUserRoleList] 2
-- =============================================
CREATE PROCEDURE [dbo].[GetUserRoleList]
	@UserID INT
AS
BEGIN
	SET NOCOUNT ON;

    SELECT 
		 A.[RoleID]
		,A.[Name]
		,A.[Description]
		,A.[EventCode]
		,A.IsActive
		,A.PasswordExpDay
		,A.IsSupplierRole
		,A.IsOoSRole
	FROM [dbo].[UserRole] A WITH(NOLOCK)
	INNER JOIN [dbo].[LinkUserRole] B WITH(NOLOCK) ON B.[RoleID] = A.[RoleID]
													  AND B.[UserID] = @UserID
	WHERE A.[IsActive] = 1
	
END
GO

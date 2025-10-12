USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetUserRoleDetailsByUser]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects the details for the specified UserRole
-- =============================================
CREATE PROCEDURE [dbo].[GetUserRoleDetailsByUser]
(
	@UserID int
)
AS
BEGIN
	SET NOCOUNT ON;

	SELECT
        UR.RoleID,
        UR.Name,
        UR.Description,
        UR.IsActive,
		UR.EventCode,
		UR.PasswordExpDay,
		UR.IsSupplierRole,
		UR.IsOoSRole    
	FROM
		LinkUserRole LUR WITH(NOLOCK)
        INNER JOIN UserRole UR WITH(NOLOCK)
			ON UR.RoleID = LUR.RoleID
			AND UR.IsSupplierRole = 0
	WHERE
		LUR.UserID = @UserID
END


GO

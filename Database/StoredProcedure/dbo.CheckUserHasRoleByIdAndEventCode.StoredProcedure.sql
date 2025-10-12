USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[CheckUserHasRoleByIdAndEventCode]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
--=============================================
-- Author:		Christo Steyn
-- Create date:
-- Description:	Check whether a user has a specified role
-- =============================================
CREATE PROCEDURE [dbo].[CheckUserHasRoleByIdAndEventCode]
(
	@UserID INT,
	@RoleEventCode varchar(500),
	@UserHasRole BIT OUTPUT
)
AS
BEGIN
	SET NOCOUNT ON;
	SET @UserHasRole = 0;

	IF EXISTS(SELECT 1 FROM LinkUserRole L WITH(NOLOCK) 
					   INNER JOIN UserRole r on L.RoleID = r.RoleID
						WHERE UserID = @UserID AND r.EventCode = @RoleEventCode)
		SET @UserHasRole = 1;
	ELSE
		SET @UserHasRole = 0;
END
GO

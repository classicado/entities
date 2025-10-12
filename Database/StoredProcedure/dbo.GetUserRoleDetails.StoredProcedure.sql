USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetUserRoleDetails]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects the details for the specified UserRole
-- =============================================
CREATE PROCEDURE [dbo].[GetUserRoleDetails]
(
	@RoleID int
)
AS
BEGIN
	SET NOCOUNT ON;

	SELECT
        RoleID,
        Name,
        Description,
        IsActive,
		PasswordExpDay,
		IsSupplierRole,
		IsOoSRole  
	FROM
        UserRole WITH(NOLOCK)
	WHERE
		RoleID = @RoleID
END

GO

USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetUserRoleListSearch]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects a list of all UserRole for the search criteria
-- =============================================
CREATE PROCEDURE [dbo].[GetUserRoleListSearch]
(
	@SearchValue Varchar(500)
)
AS
BEGIN
	SET NOCOUNT ON;

	SET @SearchValue = ISNULL(@SearchValue, '')

	SELECT
        RoleID,
		Name,
		Description,
		IsActive,
		EventCode,
		PasswordExpDay,
		IsSupplierRole,
		IsOoSRole
	FROM
        UserRole WITH(NOLOCK)
	WHERE
		(
			Name Like '%' + @SearchValue + '%'
			OR
			Description Like '%' + @SearchValue + '%'
		)
		AND IsActive = 1
	ORDER BY
		Name
END

GO

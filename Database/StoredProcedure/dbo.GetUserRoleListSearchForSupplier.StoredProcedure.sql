USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetUserRoleListSearchForSupplier]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects a list of all UserRole for the search criteria
-- =============================================
CREATE PROCEDURE [dbo].[GetUserRoleListSearchForSupplier]
(
	@SearchValue Varchar(500),
	@IsSupplierRole Bit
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
		PasswordExpDay,
		IsSupplierRole,
        IsOoSRole
	FROM
        UserRole WITH(NOLOCK)
	WHERE
		IsSupplierRole = @IsSupplierRole
		AND (
			Name Like '%' + @SearchValue + '%'
			OR
			Description Like '%' + @SearchValue + '%'
		)
	ORDER BY
		Name
END

GO

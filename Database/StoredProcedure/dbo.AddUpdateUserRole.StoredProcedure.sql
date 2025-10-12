USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateUserRole]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Inserts or updates a UserRole
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateUserRole]
(
@RoleID int,
@Name varchar(250),
@Description varchar(250),
@IsActive bit,
@PasswordExpDay Int,
@IsSupplierRole Bit,
@RoleIDOut int Output,
@IsOoSRole Bit = 0
)
AS
BEGIN
	SET NOCOUNT ON;

--Check to insert
IF(@RoleID = 0)
BEGIN

INSERT INTO [dbo].[UserRole]
(
    [Name],
    [Description],
    [IsActive],
	[PasswordExpDay],
    [IsSupplierRole],
	[IsOoSRole]
)
VALUES
(
    @Name,
    @Description,
    @IsActive,
    @PasswordExpDay,
	@IsSupplierRole,
	@IsOoSRole
)

SET @RoleIDOut = SCOPE_IDENTITY()

END
ELSE
BEGIN

UPDATE [dbo].[UserRole]
SET
    [Name] = @Name,
    [Description] = @Description,
    [IsActive] = @IsActive,
	[PasswordExpDay] = @PasswordExpDay,
	[IsSupplierRole] = @IsSupplierRole,
	[IsOoSRole] = @IsOoSRole
    
WHERE
    RoleID = @RoleID

SET @RoleIDOut = @RoleID
END
END

GO

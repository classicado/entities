USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[DeleteUserRole]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Delete the specified UserRole
-- =============================================
CREATE PROCEDURE [dbo].[DeleteUserRole]
(
	@RoleID int
)
AS
BEGIN
	SET NOCOUNT ON;

    DELETE FROM UserRole
    WHERE RoleID = @RoleID

END

GO

USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[DeleteLinkUserRole]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Christo Steyn
-- Create date:
-- Description:	Delete the specified DeleteLinkUserRole
-- =============================================
CREATE PROCEDURE [dbo].[DeleteLinkUserRole]
(
    @UserID int,
	@RoleID int
    
)
AS
BEGIN
	SET NOCOUNT ON;

    DELETE FROM LinkUserRole
    WHERE
        UserID = @UserID AND RoleID = @RoleID       

END

GO

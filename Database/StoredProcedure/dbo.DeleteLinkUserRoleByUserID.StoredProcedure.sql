USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[DeleteLinkUserRoleByUserID]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Kgaugelo Ledwaba
-- Create date: 2016-04-12
-- Description:	Delete All User Assigned Roles
-- =============================================
CREATE PROCEDURE [dbo].[DeleteLinkUserRoleByUserID] 
	-- Add the parameters for the stored procedure here
	@UserID int = null
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;

    DELETE FROM [dbo].[LinkUserRole]
    WHERE UserID = @UserID
END

GO

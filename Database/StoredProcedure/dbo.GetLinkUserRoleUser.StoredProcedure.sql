USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetLinkUserRoleUser]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Wickus Odendaal
-- Create date: 2016-09-07
-- Description:	Get user roles based on userid
-- =============================================
CREATE PROCEDURE [dbo].[GetLinkUserRoleUser]
	@UserID INT
AS
BEGIN
	SET NOCOUNT ON;

	SELECT 
	    [LinkUserRoleID]
	   ,[UserID]
	   ,[RoleID] 
	FROM [dbo].[LinkUserRole]
	WHERE
	[UserID] = @UserID;
END
GO

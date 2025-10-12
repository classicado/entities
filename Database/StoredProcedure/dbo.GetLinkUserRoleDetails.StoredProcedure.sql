USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetLinkUserRoleDetails]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects the details for the specified LinkUserRole
-- =============================================
CREATE PROCEDURE [dbo].[GetLinkUserRoleDetails]
(
	@LinkUserRoleID int
)
AS
BEGIN
	SET NOCOUNT ON;

	SELECT
        LinkUserRoleID,
        UserID,
        RoleID
        
	FROM
        LinkUserRole WITH(NOLOCK)
	WHERE
		LinkUserRoleID = @LinkUserRoleID
END

GO

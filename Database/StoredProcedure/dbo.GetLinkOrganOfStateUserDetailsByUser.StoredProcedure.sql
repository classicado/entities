USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetLinkOrganOfStateUserDetailsByUser]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Christo Steyn
-- Create date: 24-02-2016
-- Description:	Selects the details for the specified LinkOrganOfStateUser
-- =============================================

-- Author:		Ndamu Savhase
-- Create date: 06-09-2016
-- Description:	Modified the where clause to only filter with UserId
-- =============================================
CREATE PROCEDURE [dbo].[GetLinkOrganOfStateUserDetailsByUser]
(
    @UserID int    
)
AS
BEGIN
	SET NOCOUNT ON;

	SELECT
        [OrganOfStateID],
        [RoleID],
        [UserID]        
	FROM
        [LinkOrganOfStateUser]
	WHERE 
        UserID = @UserID        
END
GO

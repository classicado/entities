USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetLinkRoleViewActionsListSearch]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects a list of all LinkRoleViewActions for the search criteria
-- =============================================
CREATE PROCEDURE [dbo].[GetLinkRoleViewActionsListSearch]
(
	@SearchValue Varchar(500)
)
AS
BEGIN
	SET NOCOUNT ON;

	SET @SearchValue = ISNULL(@SearchValue, '')

	SELECT
        LinkRoleViewActionID,
		RoleID,
        LinkViewActionID
        
	FROM
        LinkRoleViewActions WITH(NOLOCK)
END

GO

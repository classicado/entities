USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetLinkViewServiceActionsListSearch]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects a list of all LinkViewServiceActions for the search criteria
-- =============================================
CREATE PROCEDURE [dbo].[GetLinkViewServiceActionsListSearch]
(
	@SearchValue Varchar(500)
)
AS
BEGIN
	SET NOCOUNT ON;

	SET @SearchValue = ISNULL(@SearchValue, '')

	SELECT
        LinkViewServiceActionID,
		ServiceControllerActionID,
        SystemViewID
        
	FROM
        LinkViewServiceActions WITH(NOLOCK)
END

GO

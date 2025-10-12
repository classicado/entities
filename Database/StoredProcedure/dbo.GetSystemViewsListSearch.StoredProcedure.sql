USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetSystemViewsListSearch]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects a list of all SystemViews for the search criteria
-- =============================================
CREATE PROCEDURE [dbo].[GetSystemViewsListSearch]
(
	@SearchValue Varchar(500)
)
AS
BEGIN
	SET NOCOUNT ON;

	SET @SearchValue = ISNULL(@SearchValue, '')

	SELECT
        SystemViewID,
		Name,
        Description,
        EventCode
        
	FROM
        SystemViews WITH(NOLOCK)
	WHERE
		(
			Name Like '%' + @SearchValue + '%'
			OR
			Description Like '%' + @SearchValue + '%'
		)
	ORDER BY
		Name, Description
END

GO

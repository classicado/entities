USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetSystemActionsListSearch]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects a list of all SystemActions for the search criteria
-- =============================================
CREATE PROCEDURE [dbo].[GetSystemActionsListSearch]
(
	@SearchValue Varchar(500)
)
AS
BEGIN
	SET NOCOUNT ON;

	SET @SearchValue = ISNULL(@SearchValue, '')

	SELECT
        SystemActionID,
		Name,
        EventCode
        
	FROM
        SystemActions WITH(NOLOCK)
	WHERE
		(
			Name Like '%' + @SearchValue + '%'
		)
	ORDER BY
		Name
END

GO

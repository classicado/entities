USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetServiceActionsListSearch]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects a list of all ServiceActions for the search criteria
-- =============================================
CREATE PROCEDURE [dbo].[GetServiceActionsListSearch]
(
	@SearchValue Varchar(500)
)
AS
BEGIN
	SET NOCOUNT ON;

	SET @SearchValue = ISNULL(@SearchValue, '')

	SELECT
        ServiceActionID,
		ActionName
        
	FROM
        ServiceActions WITH(NOLOCK)
	WHERE
		(
			ActionName Like '%' + @SearchValue + '%'
		)
	ORDER BY
		ActionName
END

GO

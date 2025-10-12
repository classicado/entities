USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDRequestStateListSearch]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects a list of all MDRequestState for the search criteria
-- =============================================
CREATE PROCEDURE [dbo].[GetMDRequestStateListSearch]
(
	@SearchValue Varchar(500)
)
AS
BEGIN
	SET NOCOUNT ON;

	SET @SearchValue = ISNULL(@SearchValue, '')

	SELECT
        RequestStateID,
		Name,
        Description
        
	FROM
        MDRequestState WITH(NOLOCK)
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

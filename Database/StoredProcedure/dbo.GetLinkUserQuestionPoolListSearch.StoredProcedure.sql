USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetLinkUserQuestionPoolListSearch]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects a list of all LinkUserQuestionPool for the search criteria
-- =============================================
CREATE PROCEDURE [dbo].[GetLinkUserQuestionPoolListSearch]
(
	@SearchValue Varchar(500)
)
AS
BEGIN
	SET NOCOUNT ON;

	SET @SearchValue = ISNULL(@SearchValue, '')

	SELECT
        [UserID],
        [UserQuestionPoolID],
        [UserValue]
        
	FROM
        [LinkUserQuestionPool] WITH(NOLOCK)
	WHERE
		(
			[UserValue] Like '%' + @SearchValue + '%'
		)
	ORDER BY
		[UserValue]
END
GO

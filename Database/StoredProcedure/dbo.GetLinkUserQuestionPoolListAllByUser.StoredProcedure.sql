USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetLinkUserQuestionPoolListAllByUser]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Dezi van Vuuren
-- Create date:
-- Description:	Selects a list of all LinkUserQuestionPool for the search criteria
-- =============================================
CREATE PROCEDURE [dbo].[GetLinkUserQuestionPoolListAllByUser]
(
	@UserID Int
)
AS
BEGIN
	SET NOCOUNT ON;
	
	SELECT
        [UserID],
        [UserQuestionPoolID],
        [UserValue]
        
	FROM
        [LinkUserQuestionPool] WITH(NOLOCK)
	WHERE
		UserID = @UserID
END

GO

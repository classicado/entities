USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetUserSystemNewsList]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects a list of all SystemNews for the search criteria
-- =============================================
CREATE PROCEDURE [dbo].[GetUserSystemNewsList]
(
  	@UserID int
)
AS
BEGIN
	SET NOCOUNT ON;
	SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;

	SELECT
	    N.[UserNewsFeedID],
        N.[SystemNewsID],
        N.[UserID],
		N.[ReadDate]
	FROM
        [dbo].[UserNewsFeed] N
		LEFT JOIN [dbo].[User] U ON U.UserID = N.UserID
		LEFT JOIN [dbo].[SystemNews] S ON S.SystemNewsID = N.SystemNewsID
	WHERE N.UserID = @UserID
	ORDER BY
		[DatePosted] Desc
END

GO

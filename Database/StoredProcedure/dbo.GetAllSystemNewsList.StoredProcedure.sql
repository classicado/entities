USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetAllSystemNewsList]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects a list of all SystemNews for the search criteria
-- =============================================
CREATE PROCEDURE [dbo].[GetAllSystemNewsList]
AS
BEGIN
	SET NOCOUNT ON;
	SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;

	SELECT
        N.[SystemNewsID],
        N.[SystemNewsCategoryID],
		N.[Title],
        N.[IsActive],
        N.[IsPinned],
        N.[DatePosted],
        N.[Summary],
        N.[NewsContent],
        N.[CoverImage],
        N.[CreatedDate],
        N.[CreatedUserID],
        N.[EditDate],
        N.[EditUserID],
		C.[Name] AS [CategoryName],
		C.IconUrl,
		C.IconColorCode  
	FROM
        [SystemNews] N
		INNER JOIN MDSystemNewsCategories C
			ON C.SystemNewsCategoryID = N.SystemNewsCategoryID
	ORDER BY
		[DatePosted] Desc
END

GO

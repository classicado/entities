USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetLatestSystemNewsByID]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Nhlamulo Shingange
-- Create date:
-- Description:	Selects a list of all SystemNews for the search criteria
-- =============================================
CREATE PROCEDURE [dbo].[GetLatestSystemNewsByID]
(
   	@SystemNewsID int
)
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;
	SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;
    -- Insert statements for procedure here
	SELECT top 1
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
    WHERE N.SystemNewsID = @SystemNewsID

	ORDER BY N.[CreatedDate] DESC
END

GO

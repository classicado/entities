USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetSystemNewsListSearch]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
CREATE    PROCEDURE [dbo].[GetSystemNewsListSearch]
(
	@SearchValue Varchar(500),
	@SystemNewsCategoryID Int,
	@UserID Int,
	@IsAdminScreen Bit
)
AS
BEGIN
	SET NOCOUNT ON;
	SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;

	DECLARE @UserCreateDate	datetime = (select top 1 c.CreateDate from ContactDetails c where c.UserID = @UserID )

	SET @SearchValue = ISNULL(@SearchValue, '')
	DECLARE @TopItems int

	set @TopItems = IIF(@IsAdminScreen = 1, 99999, 500);

	SELECT top(@TopItems)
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
		INNER JOIN MDSystemNewsCategories C ON C.SystemNewsCategoryID = N.SystemNewsCategoryID and N.DatePosted >= @UserCreateDate
	WHERE
		(
			[Summary] Like '%' + @SearchValue + '%'
			OR
			[Title] Like '%' + @SearchValue + '%'
		)
		AND 
		(
			(@IsAdminScreen = 0 AND N.[IsActive] = 1)
			OR
			(@IsAdminScreen = 1)
		)
		AND
		(
			@SystemNewsCategoryID = 0
			OR
			N.SystemNewsCategoryID = @SystemNewsCategoryID
		)
		AND 
		(
			(
				@IsAdminScreen = 0
				AND
				(
					EXISTS (
						SELECT
							LUR.RoleID
						FROM
							LinkUserRole LUR
							INNER JOIN LinkSystemNewsRoles LR ON LR.SystemNewsID = N.SystemNewsID AND LR.RoleID = LUR.RoleID
						WHERE
							LUR.UserID = @UserID
					)
					OR
					C.PopulateSystemNotifications = 1
				)
			)
			OR
			(
				@IsAdminScreen = 1
				AND EXISTS (
					SELECT
						LUR.RoleID
					FROM
						LinkUserRole LUR
						INNER JOIN UserRole UR ON LUR.RoleID = UR.RoleID
					WHERE
						LUR.UserID = @UserID AND UR.EventCode = 'ROLE_SYSTEM_NEWS_CONTENT_ADMIN'
				)
			)
		)
	ORDER BY
		[DatePosted] Desc
END
GO

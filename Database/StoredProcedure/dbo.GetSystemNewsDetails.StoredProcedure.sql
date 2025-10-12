USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetSystemNewsDetails]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects the details for the specified SystemNews
-- =============================================
CREATE PROCEDURE [dbo].[GetSystemNewsDetails]
(
    @SystemNewsID int,
    @UserID Int,
	@IsAdminScreen Bit
)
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
	WHERE
		N.SystemNewsID = @SystemNewsID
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
							INNER JOIN LinkSystemNewsRoles LR
								ON LR.SystemNewsID = N.SystemNewsID
								AND LR.RoleID = LUR.RoleID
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
						INNER JOIN UserRole UR
							ON LUR.RoleID = UR.RoleID
					WHERE
						LUR.UserID = @UserID AND UR.EventCode = 'ROLE_SYSTEM_NEWS_CONTENT_ADMIN'
				)
			)
		)
END
GO

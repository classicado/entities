USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetSystemNewsCategoryCounts]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE    PROCEDURE [dbo].[GetSystemNewsCategoryCounts]
(
	@UserID Int
)
AS
BEGIN
	SET NOCOUNT ON;
	SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;

	DECLARE @UserCreateDate	datetime = (select top 1 c.CreateDate from ContactDetails c where c.UserID = @UserID )

	CREATE TABLE #NewsCategoryCounts
	(
		SystemNewsCategoryID Int null,
		Name Varchar(200) null,
		Code varchar(10) null,
		IsActive bit null,
		EffectiveDate datetime null,
		IconUrl varchar(500) null,
		IconColorCode varchar(50) null,
		ShowFromAndToDate bit null,
		PopulateSystemNotifications bit null,
		[Count] int null
	)

	insert into #NewsCategoryCounts
    SELECT
		C.SystemNewsCategoryID,
		C.Name,
		C.Code,
		C.IsActive,
		C.EffectiveDate,
		C.IconUrl,
		C.IconColorCode,
		C.ShowFromAndToDate,
		C.PopulateSystemNotifications,
		Count(distinct N.SystemNewsID) AS [Count]
	FROM 
		MDSystemNewsCategories C
		INNER JOIN SystemNews N ON N.SystemNewsCategoryID = C.SystemNewsCategoryID AND N.IsActive = 1 and N.DatePosted >= @UserCreateDate
		INNER JOIN LinkSystemNewsRoles LR ON LR.SystemNewsID = N.SystemNewsID
		INNER JOIN LinkUserRole LUR ON LUR.RoleID = LR.RoleID AND LUR.UserID = @UserID
	GROUP BY
		C.SystemNewsCategoryID,
		C.Name,
		C.Code,
		C.IsActive,
		C.EffectiveDate,
		C.IconUrl,
		C.IconColorCode,
		C.ShowFromAndToDate,
		C.PopulateSystemNotifications

	INSERT INTO #NewsCategoryCounts
	SELECT
		C.SystemNewsCategoryID,
		C.Name,
		C.Code,
		C.IsActive,
		C.EffectiveDate,
		C.IconUrl,
		C.IconColorCode,
		C.ShowFromAndToDate,
		C.PopulateSystemNotifications,
		Count(N.SystemNewsID) AS [Count]
	FROM
		MDSystemNewsCategories C
		INNER JOIN SystemNews N ON N.SystemNewsCategoryID = C.SystemNewsCategoryID AND N.IsActive = 1 and N.DatePosted >= @UserCreateDate
	WHERE C.PopulateSystemNotifications = 1
	GROUP BY
		C.SystemNewsCategoryID,
		C.Name,
		C.Code,
		C.IsActive,
		C.EffectiveDate,
		C.IconUrl,
		C.IconColorCode,
		C.ShowFromAndToDate,
		C.PopulateSystemNotifications

	select * from #NewsCategoryCounts order by name
	DROP TABLE #NewsCategoryCounts

END
GO

USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetAllActiveSystemNews]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Nhlamulo Shingange
-- Create date:
-- Description:	Selects a list of all SystemNews for the search criteria
-- =============================================
CREATE PROCEDURE [dbo].[GetAllActiveSystemNews]
AS
BEGIN

--Declare a new variable to handle the current post date

	DECLARE @CurrentDate varchar(50) =  (SELECT DATEFROMPARTS(YEAR(GETDATE()), MONTH(GETDATE()), DAY(GETDATE()))) --Mphoke implemented this part aim is to get the current posts
	SET NOCOUNT ON;
	SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;
	

	
	WITH cte as 
	(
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
			C.IconColorCode ,
			s.SystemNotificationsID,
			s.EndDate
		FROM
			[SystemNews] N
			INNER JOIN MDSystemNewsCategories C ON C.SystemNewsCategoryID = N.SystemNewsCategoryID 
			LEFT JOIN LinkSystemNotificationsSystemNews l on l.SystemNewsID = N.SystemNewsID
			LEFT JOIN SystemNotifications s on s.SystemNotificationsID = l.SystemNotificationsID
		WHERE N.IsActive = 1 
		and  DatePosted >= @CurrentDate-- This is released this month and we only want to keep record of the news feed posted this from this time onwards
	 
	)
	select * from cte 
	where SystemNotificationsID is null or 
		(SystemNotificationsID is not null and EndDate > GETDATE()) 
	 
	ORDER BY
		[DatePosted] Desc
END
GO

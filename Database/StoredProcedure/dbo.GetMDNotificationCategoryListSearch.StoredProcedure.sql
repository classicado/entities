USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDNotificationCategoryListSearch]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Retrieves list of notification categories
-- =============================================
CREATE PROCEDURE [dbo].[GetMDNotificationCategoryListSearch]
	@SearchValue Varchar(500)
AS
BEGIN
	SET NOCOUNT ON;

	SET @SearchValue = ISNULL(@SearchValue, '');

	SELECT
         [NotificationCategoryID]
        ,[Name]
	FROM [dbo].[MDNotificationCategory] WITH(NOLOCK)
	WHERE
		([Name] Like '%' + @SearchValue + '%')
	ORDER BY
		[Name];
END
GO

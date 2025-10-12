USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDNotificationCategoryDetails]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Retrieves list of notification category details
-- =============================================
CREATE PROCEDURE [dbo].[GetMDNotificationCategoryDetails]
AS
BEGIN
	SET NOCOUNT ON;

	SELECT
        [NotificationCategoryID]
       ,[Name]
	FROM
        [dbo].[MDNotificationCategory] WITH(NOLOCK)
	ORDER BY 
		[Name];
END
GO

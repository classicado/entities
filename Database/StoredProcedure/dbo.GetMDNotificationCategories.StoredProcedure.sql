USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDNotificationCategories]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Retrieves list of notification categories
-- =============================================
CREATE PROCEDURE [dbo].[GetMDNotificationCategories]
AS
    BEGIN
        SET NOCOUNT ON;
	
        SELECT 
			NotificationCategoryID,
			Name
		FROM
			MDNotificationCategory
    END


GO

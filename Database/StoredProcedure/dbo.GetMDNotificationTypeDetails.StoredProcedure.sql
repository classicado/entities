USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDNotificationTypeDetails]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Retrieves list of notification type details
-- =============================================
CREATE PROCEDURE [dbo].[GetMDNotificationTypeDetails]
AS
BEGIN
	SET NOCOUNT ON;

	SELECT
		 [NotificationTypeID]
		,[NotificationCategoryID]
		,[Name]
		,[Description]
		,[Code]
		,[IsActive]
	FROM
        [dbo].[MDNotificationType] WITH(NOLOCK);
END
GO

USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetLinkRequestNotification]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Retrieves list of GetLinkRequestNotification
-- =============================================
CREATE PROCEDURE [dbo].[GetLinkRequestNotification]
AS
BEGIN
	SET NOCOUNT ON;

	SELECT
        [RequestDetailID]
       ,[RequestNotificationID]
	FROM
        [dbo].[LinkRequestNotification] WITH(NOLOCK);
END
GO

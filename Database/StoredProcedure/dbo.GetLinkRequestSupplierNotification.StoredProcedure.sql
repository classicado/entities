USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetLinkRequestSupplierNotification]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Retrieves list of GetLinkRequestSupplierNotification
-- =============================================
CREATE PROCEDURE [dbo].[GetLinkRequestSupplierNotification]
AS
BEGIN
	SET NOCOUNT ON;

	SELECT
        [RequestSupplierIdentificationID]
       ,[RequestNotificationID]
	FROM
        [dbo].[LinkRequestSupplierNotification] WITH(NOLOCK);
END
GO

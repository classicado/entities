USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetLinkMasterSupplierNotification]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Retrieves list of LinkMasterSupplierNotification
-- =============================================
CREATE PROCEDURE [dbo].[GetLinkMasterSupplierNotification]
AS
BEGIN
	SET NOCOUNT ON;

	SELECT
        [MasterSupplierIdentificationID]
       ,[MasterNotificationID]
	FROM
        [dbo].[LinkMasterSupplierNotification] WITH(NOLOCK);
END
GO

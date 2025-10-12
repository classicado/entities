USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[DeleteLinkMasterSupplierNotification]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Retrieves list of GetLinkRequestSupplierNotification
-- =============================================
CREATE PROCEDURE [dbo].[DeleteLinkMasterSupplierNotification]
	 @MasterSupplierIdentificationID INT
	,@MasterNotificationID INT
AS
BEGIN
	SET NOCOUNT ON;

    DELETE FROM [dbo].[LinkMasterSupplierNotification]
    WHERE
	MasterSupplierIdentificationID = @MasterSupplierIdentificationID
	AND MasterNotificationID = [MasterNotificationID];
END

GO

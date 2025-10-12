USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateLinkRequestSupplierNotification]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Christo Steyn
-- Create date:
-- Description:	Saves a supplier notification link
-- Usage exec [dbo].[[AddUpdateLinkRequestSupplierNotification]] 4, 0
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateLinkRequestSupplierNotification]
    @RequestSupplierIdentificationID INT
   ,@RequestNotificationID INT
AS
BEGIN
    SET NOCOUNT ON;
	
	INSERT INTO [dbo].[LinkRequestSupplierNotification]
		([RequestSupplierIdentificationID]
		,[RequestNotificationID])
    VALUES
        (@RequestSupplierIdentificationID
        ,@RequestNotificationID);        
END
GO

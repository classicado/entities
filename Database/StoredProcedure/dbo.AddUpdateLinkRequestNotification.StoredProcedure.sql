USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateLinkRequestNotification]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Christo Steyn
-- Create date:
-- Description:	Saves a supplier request notification link
-- Usage exec [dbo].[AddUpdateLinkRequestNotification] 4, 0
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateLinkRequestNotification]
    @RequestDetailID INT
   ,@RequestNotificationID INT
AS
BEGIN
    SET NOCOUNT ON;

    INSERT  INTO [dbo].[LinkRequestNotification]
		([RequestDetailID]
		,[RequestNotificationID])
    VALUES
            (@RequestDetailID
            ,@RequestNotificationID);
        
END
GO

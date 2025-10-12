USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[DeleteSystemNotifications]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Wickus Odendaal
-- Create date: 2015-09-14
-- Description:	Delete the specified SystemNotifications
-- =============================================
CREATE PROCEDURE [dbo].[DeleteSystemNotifications]
    @SystemNotificationsID INT
AS
    BEGIN
        SET NOCOUNT ON;

        DELETE FROM
            [dbo].[SystemNotifications]
        WHERE
            [SystemNotificationsID] = @SystemNotificationsID;
    END
GO

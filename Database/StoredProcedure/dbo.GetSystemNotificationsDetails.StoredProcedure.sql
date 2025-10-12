USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetSystemNotificationsDetails]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Wickus Odendaal
-- Create date: 2015-09-14
-- Description:	Selects the details for the specified SystemNotifications
-- =============================================
CREATE PROCEDURE [dbo].[GetSystemNotificationsDetails]
    @SystemNotificationsID INT
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
         [SystemNotificationsID]
        ,[StartDate]
        ,[EndDate]
		,[Severity]
        ,[Description]
        ,[CreatedUserID]
        ,[CreatedDate]
        ,[EditUserID]
        ,[EditDate]
    FROM
        [dbo].[SystemNotifications] WITH(NOLOCK)
    WHERE
        [SystemNotificationsID] = @SystemNotificationsID;
END
GO

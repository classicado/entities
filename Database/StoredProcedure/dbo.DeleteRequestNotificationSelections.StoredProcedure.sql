USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[DeleteRequestNotificationSelections]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Christo Steyn
-- Create date:
-- Description:	Saves a supplier request notification link
-- Usage EXEC [dbo].[DeleteRequestNotificationSelections] 5
-- =============================================
CREATE PROCEDURE [dbo].[DeleteRequestNotificationSelections]
	@RequestID INT
AS
BEGIN
    SET NOCOUNT ON;

	------------------------------------------------------------------------------------------------
	-- Get Data to remove --
    -- Notifications --
	DECLARE @LinkRequestNotifications TABLE
		([RequestNotifcationID] INT NOT NULL PRIMARY KEY);

    INSERT INTO @LinkRequestNotifications
    SELECT
        A.[RequestNotificationID]
    FROM
        [dbo].[LinkRequestNotification] A WITH (NOLOCK)
    INNER JOIN [dbo].[RequestDetail] B WITH (NOLOCK) ON B.[RequestDetailID] = A.[RequestDetailID]
    INNER JOIN [dbo].[Request] C WITH (NOLOCK) ON C.[RequestID] = B.[RequestID]
											AND C.[RequestID] = @RequestID;

	-- Request Detail Records --
    DECLARE @LinkRequestDetails TABLE
        ([RequestDetailID] INT NOT NULL PRIMARY KEY);

    INSERT INTO @LinkRequestDetails
    SELECT
        A.[RequestDetailID]
    FROM
        [dbo].[LinkRequestNotification] A WITH (NOLOCK)
    INNER JOIN [dbo].[RequestDetail] B WITH (NOLOCK) ON B.[RequestDetailID] = A.[RequestDetailID]
    INNER JOIN [dbo].[Request] C WITH (NOLOCK) ON C.[RequestID] = B.[RequestID]
												AND C.[RequestID] = @RequestID;;
	------------------------------------------------------------------------------------------------
	-- Delete from Linking Tables --
    DELETE A 
	FROM
        [dbo].[LinkRequestSupplierNotification] A
	INNER JOIN @LinkRequestNotifications B ON B.[RequestNotifcationID] = A.[RequestNotificationID];
    
	DELETE A FROM
        [dbo].[LinkRequestNotification] A
    INNER JOIN @LinkRequestNotifications B ON B.[RequestNotifcationID] = A.[RequestNotificationID];
	------------------------------------------------------------------------------------------------
	-- Delete From Subset Tables --
    DELETE A 
	FROM
        [dbo].[RequestNotification] A
    INNER JOIN @LinkRequestNotifications B ON B.[RequestNotifcationID] = A.[RequestNotificationID];
	------------------------------------------------------------------------------------------------
	-- Delete From Request Detail Tables --
    DELETE A 
	FROM
        [dbo].[RequestDetail] A
    INNER JOIN @LinkRequestDetails B ON B.[RequestDetailID] = A.[RequestDetailID];
	------------------------------------------------------------------------------------------------
END
GO

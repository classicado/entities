USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetNotifications]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Christo Steyn
-- Create date:
-- Description:	Selects a list of all RequestContact for a specified supplier
-- Usage exec [dbo].[GetNotifications] 0,8,1
-- =============================================
CREATE PROCEDURE [dbo].[GetNotifications]  
(
	@RequestSupplierIdentificationID INT,
	@MasterSupplierIdentificationID INT,
	@NotificationCategoryID INT
)
AS
    BEGIN
        SET NOCOUNT ON;
	
		IF(@RequestSupplierIdentificationID > 0 AND EXISTS(SELECT 1
								FROM RequestNotification RN
								JOIN LinkRequestSupplierNotification LRSN ON LRSN.RequestNotificationID = RN.RequestNotificationID 
																		 AND LRSN.RequestSupplierIdentificationID = @RequestSupplierIdentificationID))
			BEGIN
				IF(@NotificationCategoryID > 0)
					BEGIN
						SELECT 
							MDNT.NotificationTypeID,
							MDNT.NotificationCategoryID,
							MDNT.Name,
							MDNT.[Description],
							MDNT.Code,
							MDNT.IsActive,
							ISNULL((SELECT top 1 RN.IsActive
								FROM RequestNotification RN
								JOIN LinkRequestSupplierNotification LRSN ON LRSN.RequestNotificationID = RN.RequestNotificationID 
																		 AND LRSN.RequestSupplierIdentificationID = @RequestSupplierIdentificationID
								WHERE RN.NotificationTypeID = MDNT.NotificationTypeID
							), 0) IsSelected
						FROM
							MDNotificationType MDNT
						WHERE
							MDNT.NotificationCategoryID = @NotificationCategoryID AND IsActive = 1
					END
				ELSE
					BEGIN
						SELECT 
							MDNT.NotificationTypeID,
							MDNT.NotificationCategoryID,
							MDNT.Name,
							MDNT.[Description],
							MDNT.Code,
							MDNT.IsActive,
							ISNULL((SELECT top 1 RN.IsActive
								FROM RequestNotification RN
								JOIN LinkRequestSupplierNotification LRSN ON LRSN.RequestNotificationID = RN.RequestNotificationID 
																		 AND LRSN.RequestSupplierIdentificationID = @RequestSupplierIdentificationID
								WHERE RN.NotificationTypeID = MDNT.NotificationTypeID
							), 0) IsSelected
						FROM
							MDNotificationType MDNT
						WHERE IsActive = 1
					END				
			END
		ELSE
			BEGIN
				SELECT 
					MDNT.NotificationTypeID,
					MDNT.NotificationCategoryID,
					MDNT.Name,
					MDNT.[Description],
					MDNT.Code,
					MDNT.IsActive,
					ISNULL((SELECT top 1 MN.IsActive
						FROM MasterNotification MN
						JOIN LinkMasterSupplierNotification LMSN ON LMSN.MasterNotificationID = MN.MasterNotificationID AND LMSN.MasterSupplierIdentificationID = @MasterSupplierIdentificationID
						WHERE MN.NotificationTypeID = MDNT.NotificationTypeID
					), 0) IsSelected
				FROM
					MDNotificationType MDNT
				WHERE
					MDNT.NotificationCategoryID = @NotificationCategoryID AND IsActive = 1
			END      
    END

GO

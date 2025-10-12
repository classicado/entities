USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateMasterNotification]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
--IF EXISTS (SELECT 1 FROM sys.objects WHERE [type] = 'P' AND [name] = 'AddUpdateMasterNotification')
--DROP PROCEDURE dbo.[AddUpdateMasterNotification]
--GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Inserts or updates a MasterNotification
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateMasterNotification]
    @MasterNotificationID INT
   ,@NotificationTypeID INT
   ,@NoticationCategoryID INT
   ,@IsActive BIT
   ,@EditDate DATETIME
   ,@EditUserID INT
   ,@CreatedDate DATETIME
   ,@CreatedUserID INT
   ,@MasterNotificationIDOut INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;
        --Check to insert
    IF (@MasterNotificationID = 0)
        BEGIN
            INSERT  INTO [dbo].[MasterNotification]
				([NotificationTypeID]
				,[NoticationCategoryID]
				,[IsActive]
				,[EditDate]
				,[EditUserID]
				,[CreatedDate]
				,[CreatedUserID])
            VALUES
				(@NotificationTypeID
				,@NoticationCategoryID
				,@IsActive
				,@EditDate
				,@EditUserID
				,@CreatedDate
				,@CreatedUserID);

            SET @MasterNotificationIDOut = SCOPE_IDENTITY();
        END
    ELSE
        BEGIN
            UPDATE
                [dbo].[MasterNotification]
            SET
                [NotificationTypeID] = @NotificationTypeID
                ,[NoticationCategoryID] = @NoticationCategoryID
                ,[IsActive] = @IsActive
                ,[EditDate] = @EditDate
                ,[EditUserID] = @EditUserID
                ,[CreatedDate] = @CreatedDate
                ,[CreatedUserID] = @CreatedUserID
            WHERE
                [MasterNotificationID] = @MasterNotificationID;

            SET @MasterNotificationIDOut = @MasterNotificationID;
        END
END
GO

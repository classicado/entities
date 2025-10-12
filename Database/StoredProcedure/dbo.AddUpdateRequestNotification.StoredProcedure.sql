USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateRequestNotification]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Inserts or updates a RequestNotification
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateRequestNotification]
    @RequestNotificationID INT
   ,@NotificationTypeID INT
   ,@NotificationCategoryID INT
   ,@IsActive BIT
   ,@EditDate DATETIME
   ,@EditUser INT
   ,@CreatedDate DATETIME
   ,@CreatedUserID INT
   ,@RequestNotificationIDOut INT OUTPUT
   ,@SubmitDate DATETIME = null
AS
BEGIN
    SET NOCOUNT ON;

        --Check to insert
    IF (@RequestNotificationID = 0)
        BEGIN
            INSERT INTO [dbo].[RequestNotification]
				([NotificationTypeID]
				,[NotificationCategoryID]
				,[IsActive]
				,[EditDate]
				,[EditUser]
				,[CreatedDate]
				,[CreatedUserID]
				,[SubmitDate])
            VALUES
				(@NotificationTypeID
				,@NotificationCategoryID
				,@IsActive
				,@EditDate
				,@EditUser
				,@CreatedDate
				,@CreatedUserID
				,@SubmitDate);

            SET @RequestNotificationIDOut = SCOPE_IDENTITY();
        END
    ELSE
        BEGIN
            UPDATE
                [dbo].[RequestNotification]
            SET
                [NotificationTypeID] = @NotificationTypeID
                ,[NotificationCategoryID] = @NotificationCategoryID
                ,[IsActive] = @IsActive
                ,[EditDate] = @EditDate
                ,[EditUser] = @EditUser
                ,[CreatedDate] = @CreatedDate
                ,[CreatedUserID] = @CreatedUserID
				,[SubmitDate] = @SubmitDate
            WHERE
                [RequestNotificationID] = @RequestNotificationID;

			SET @RequestNotificationIDOut = @RequestNotificationID;
        END
END
GO

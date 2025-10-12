USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateSystemNotifications]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Wickus Odendaal
-- Create date: 2015-09-14
-- Description:	Inserts or updates a SystemNotifications
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateSystemNotifications]
    @SystemNotificationsID INT
   ,@StartDate DATETIME
   ,@EndDate DATETIME
   ,@Severity INT
   ,@Description TEXT
   ,@CreatedUserID INT
   ,@CreatedDate DATETIME
   ,@EditUserID INT
   ,@EditDate DATETIME
   ,@SystemNotificationsIDOut INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;

        --Check to insert
    IF (@SystemNotificationsID = 0)
        BEGIN
            INSERT INTO [dbo].[SystemNotifications]
				([StartDate]
				,[EndDate]
				,[Severity]
				,[Description]
				,[CreatedUserID]
				,[CreatedDate]
				,[EditUserID]
				,[EditDate])
            VALUES
				(@StartDate
				,@EndDate
				,@Severity
				,@Description
				,@CreatedUserID
				,@CreatedDate
				,@EditUserID
				,@EditDate);

            SET @SystemNotificationsIDOut = SCOPE_IDENTITY();
        END
    ELSE
        BEGIN
            UPDATE
                [dbo].[SystemNotifications]
            SET
                 [StartDate] = @StartDate
                ,[EndDate] = @EndDate
				,[Severity] = @Severity
                ,[Description] = @Description
                ,[EditUserID] = @EditUserID
                ,[EditDate] = @EditDate
            WHERE
                [SystemNotificationsID] = @SystemNotificationsID;

            SET @SystemNotificationsIDOut = @SystemNotificationsID;
        END
END
GO

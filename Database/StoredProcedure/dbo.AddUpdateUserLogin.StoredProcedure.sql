USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateUserLogin]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Inserts or updates a UserLogin
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateUserLogin]
    @UserID INT
   ,@Token UNIQUEIDENTIFIER
   ,@TokenCreatedDateTime DATETIME
   ,@TokenExpireDateTime DATETIME
AS
BEGIN
    SET NOCOUNT ON;

	--Delete existing login
	DELETE FROM [dbo].[UserLogin] WHERE UserID = @UserID

	--Insert new login
	INSERT  INTO [dbo].[UserLogin]
				([UserID]
				,[Token]
				,[TokenCreatedDateTime]
				,[TokenExpireDateTime])
            VALUES
				(@UserID
				,@Token
				,@TokenCreatedDateTime
				,@TokenExpireDateTime);
END
GO

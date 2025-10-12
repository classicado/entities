USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateUserInbox]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Dezi van Vuuren
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateUserInbox]
(
	@UserInboxID Uniqueidentifier,
	@UserID Int,
	@CommunicationTypeID Int,
	@Email Varchar(50),
	@CellphoneNumber Varchar(50),
	@Body Varchar(max),
	@IsRead Bit,
	@CreatedUserID Int,
	@CreatedDate DateTime,
	@UserInboxIDOut Uniqueidentifier Output,
	@Subject Varchar(500)
)
AS
BEGIN
	SET NOCOUNT ON;

    if not exists (select 1 from UserInbox where UserInboxID = @UserInboxID)
	BEGIN
		SET @UserInboxID = NewID()

		INSERT INTO [dbo].[UserInbox]
			   ([UserInboxID]
			   ,[UserID]
			   ,[CommunicationTypeID]
			   ,[Email]
			   ,[CellphoneNumber]
			   ,[Body]
			   ,[IsRead]
			   ,[CreatedDate]
			   ,[CreatedUserID]
			   ,[Subject])
		 VALUES
			   (@UserInboxID
			   ,@UserID
			   ,@CommunicationTypeID
			   ,@Email
			   ,@CellphoneNumber
			   ,@Body
			   ,@IsRead
			   ,@CreatedDate
			   ,@CreatedUserID
			   ,@Subject)

		Set @UserInboxIDOut = @UserInboxID
	END
	ELSE BEGIN
		UPDATE [UserInbox]
			SET IsRead = @IsRead
		WHERE
			UserInboxID = @UserInboxID

		Set @UserInboxIDOut = @UserInboxID
	END
END
GO

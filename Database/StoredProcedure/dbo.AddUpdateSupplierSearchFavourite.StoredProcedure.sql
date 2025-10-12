USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateSupplierSearchFavourite]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Dezi van uuren
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateSupplierSearchFavourite]
(
	@SupplierSearchFavouriteID Int,
	@UserID Int,
	@GovernmentTypeID Int,
	@Name Varchar(60),
	@Description Varchar(500),
	@TenderRefNumber Varchar(120),
	@IsPublishInternal Bit,
	@InternalStartDate Datetime,
	@InternalEndDate DateTime,
	@IsPublishExternal Bit,
	@ExternalStartDate DateTime,
	@ExternalEndDate DateTime,
	@CreatedUserID Int,
	@CreatedDate DateTime,
	@EditUserID Int,
	@EditDate DateTime,
	@SupplierSearchFavouriteIDOut Int OUTPUT
)
AS
BEGIN
	SET NOCOUNT ON;

    IF(@SupplierSearchFavouriteID = 0)
	BEGIN
		INSERT INTO [dbo].[SupplierSearchFavourites]
			   ([UserID]
			   ,[GovernmentTypeID]
			   ,[Name]
			   ,[Description]
			   ,[TenderRefNumber]
			   ,[IsPublishInternal]
			   ,[InternalStartDate]
			   ,[InternalEndDate]
			   ,[IsPublishExternal]
			   ,[ExternalStartDate]
			   ,[ExternalEndDate]
			   ,[CreatedUserID]
			   ,[CreatedDate]
			   ,[EditUserID]
			   ,[EditDate])
		 VALUES
			   (@UserID
			   ,@GovernmentTypeID
			   ,@Name
			   ,@Description
			   ,@TenderRefNumber
			   ,@IsPublishInternal
			   ,@InternalStartDate
			   ,@InternalEndDate
			   ,@IsPublishExternal
			   ,@ExternalStartDate
			   ,@ExternalEndDate
			   ,@CreatedUserID
			   ,@CreatedDate
			   ,@EditUserID
			   ,@EditDate)

		SET @SupplierSearchFavouriteIDOut = Scope_Identity()
	END
	ELSE BEGIN
		UPDATE [dbo].[SupplierSearchFavourites]
			SET [UserID] = @UserID
				,[GovernmentTypeID] = @GovernmentTypeID
				,[Name] = @Name
				,[Description] = @Description
				,[TenderRefNumber] = @TenderRefNumber
				,[IsPublishInternal] = @IsPublishInternal
				,[InternalStartDate] = @InternalStartDate
				,[InternalEndDate] = @InternalEndDate
				,[IsPublishExternal] = @IsPublishExternal
				,[ExternalStartDate] = @ExternalStartDate
				,[ExternalEndDate] = @ExternalEndDate
				,[EditUserID] = @EditUserID
				,[EditDate] = @EditDate
			WHERE
				SupplierSearchFavouriteID = @SupplierSearchFavouriteID
	END
END

GO

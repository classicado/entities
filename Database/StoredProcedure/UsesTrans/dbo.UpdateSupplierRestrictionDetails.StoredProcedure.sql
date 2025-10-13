USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[UpdateSupplierRestrictionDetails]    Script Date: 2025-10-12 12:09:45 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[UpdateSupplierRestrictionDetails]
    @GMCRefNumber VARCHAR(500)
   ,@SelectedRestrictionType VARCHAR(500)
   ,@SelectedRestrictionReason VARCHAR(500)
   ,@PerriodFrom DATETIME
   ,@PerriodTo DATETIME
   ,@DateInstruction DATETIME
   ,@SelectedRestrictingOoS VARCHAR(500)
   ,@Comment VARCHAR(MAX)
   ,@SupplierRestrictionID int
   ,@UserID int
   ,@NotificationEmails VARCHAR(MAX)
AS
BEGIN
    SET NOCOUNT ON;

		BEGIN TRANSACTION;

			Update SupplierRestriction

			SET         GMCRefNumber = @GMCRefNumber,
						MDGovermentTypeID = @SelectedRestrictingOoS,
						MDSupplierRestrictionTypeID = @SelectedRestrictionType,
						MDSupplierRestrictionRejectionReasonID = @SelectedRestrictionReason,
						DateInstruction  = @DateInstruction,
						PeriodFrom = @PerriodFrom,
						PeriodTo = @PerriodTo,
						EditUserID = @UserID,
						EditDate = GETDATE()
			WHERE SupplierRestrictionID = @SupplierRestrictionID


			---update log table

			Declare @logId int;
			select top 1  @logId = SupplierRestrictionID from SupplierRestrictionLog
			where SupplierRestrictionID = (select top 1 SupplierRestrictionID from SupplierRestriction where SupplierRestrictionID = @SupplierRestrictionID) 
			order by LogCreatedDate desc

			--------Insert into log table
			INSERT INTO [dbo].[SupplierRestrictionLog]
				   ([GMCRefNumber]
				   ,[PeriodFrom]
				   ,[PeriodTo]
				   ,[DateInstruction]
				   ,[MDSupplierRestrictionStatusID]
				   ,[MDGovermentTypeID]
				   ,[CompanyIDNumber]
				   ,[LegalName]
				   ,[TradingName]
				   ,[SupplierType]
				   ,[SupplierSubType]
				   ,[CreatedUserID]
				   ,[CreatedDate]
				   ,[IsActive]
				   ,[Deleted]
				   ,[SupplierNumber]
				   ,[MDSupplierRestrictionTypeID]
				   ,[IdentificationNumber]
				   ,[IDTypeId]
				   ,[MDSupplierRestrictionRejectionReasonID]
				   ,SupplierRestrictionID)
			SELECT
				@GMCRefNumber,
				@PerriodFrom,
				@PerriodTo,
				@DateInstruction,
				MDSupplierRestrictionStatusID,
				MDGovermentTypeID,
				CompanyIDNumber,
				LegalName,
				TradingName,
				SupplierType,
				SupplierSubType,
				@UserID,
				GETDATE(),
				1,
				0,
				SupplierNumber,
				CONVERT(INT, @SelectedRestrictionType),
				IdentificationNumber,
				IDTypeId,
				@SelectedRestrictionReason,
				SupplierRestrictionID
			FROM [dbo].[SupplierRestriction]
			where SupplierRestrictionID = @SupplierRestrictionID


			IF @Comment IS NOT NULL AND @Comment <> ''
				BEGIN
					-- insert comment
					INSERT INTO SupplierRestrictionComment(
								Comment
								,IsActive
								,Deleted
								,SupplierRestrictionID
								,CreatedDate
								,CreatedUserId)
					VALUES (
							@Comment
							,1
							,0
							,@SupplierRestrictionID
							,GETDATE()
							,@UserID)
				END 

				--Update Notification Emails 
				DELETE FROM SupplierRestrictionEmails WHERE SupplierRetrictionID = @SupplierRestrictionID;

				INSERT INTO [dbo].[SupplierRestrictionEmails]
				   ([SupplierRetrictionID]
				   ,[EmailAddress]) SELECT @SupplierRestrictionID, Item from dbo.SplitString(@NotificationEmails, '|') 

		COMMIT TRANSACTION;
END
GO

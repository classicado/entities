USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AuthoriseSupplierRestriction]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE  PROCEDURE [dbo].[AuthoriseSupplierRestriction]
	@SupplierRestrictionId int
   ,@Comment  VARCHAR(500)
   ,@ReasonForRejection int
   ,@Approved bit
   ,@Rejected bit
   ,@Revise bit
   ,@CreatedUserID int
AS
BEGIN
    SET NOCOUNT ON;

		BEGIN TRANSACTION;

		Declare @DateFrom datetime;
		Declare @DateTo datetime;
		Declare @StatusCode varchar;
		Declare @restrictionId int;
		Declare @SupplierNumber nvarchar(30);

		SELECT @DateFrom = PeriodFrom, @DateTo = PeriodTo , @SupplierNumber = SupplierNumber
		FROM SupplierRestriction
		WHERE SupplierRestrictionID = @SupplierRestrictionId



		DECLARE @MasterSupplerID int = (SELECT TOP 1 MasterSupplierIdentificationID
												FROM MasterSupplierIdentification WHERE SupplierNumber = @SupplierNumber);

		-- Check if supplier exist
		IF @Approved = 1
		BEGIN

			IF GETDATE() >= @DateFrom
				BEGIN
						Update SupplierRestriction
						set MDSupplierRestrictionStatusID = (
															  Select MDSupplierRestrictionStatusID
															  From MDSupplierRestrictionStatus
															  Where EventCode = 'RESTRICTED'
															),
							EditDate = GETDATE(),
							EditUserID = @CreatedUserID,
							AuthorisedBy =  @CreatedUserID,
							AuthorisedDate = GETDATE()
						Where SupplierRestrictionID = @SupplierRestrictionId
						SET @StatusCode = 'RESTRICTED';

						------Insert restriction comment
						IF @Comment IS NOT NULL AND @Comment <> ''
						BEGIN
							INSERT INTO [dbo].[SupplierRestrictionComment]
								(CreatedDate, CreatedUserId, IsActive, Deleted, Comment, SupplierRestrictionID)
							Values(GETDATE(), @CreatedUserID, 1, 0, @Comment, @SupplierRestrictionId)
						END	
						
						EXEC [dbo].[RestrictRemoveSupplierAndDirector] @SupplierRestrictionId = @SupplierRestrictionId, 
																						  @UserId = @CreatedUserID, @IsActive = 1;
				END
			ELSE
				BEGIN
				Update SupplierRestriction
				set MDSupplierRestrictionStatusID = (
													  Select MDSupplierRestrictionStatusID
													  From MDSupplierRestrictionStatus
													  Where EventCode = 'RESTRICTION_AUTHORISED'
													),
				    AuthorisedBy = @CreatedUserID,
					AuthorisedDate = GETDATE()
				Where SupplierRestrictionID = @SupplierRestrictionId
				SET @StatusCode = 'RESTRICTION_AUTHORISED';

				------Insert restriction comment
				IF @Comment IS NOT NULL AND @Comment <> ''
				BEGIN
					INSERT INTO [dbo].[SupplierRestrictionComment]
						(CreatedDate, CreatedUserId, IsActive, Deleted, Comment, SupplierRestrictionID)
					Values(GETDATE(), @CreatedUserID, 1, 0, @Comment, @SupplierRestrictionId)
				END
			END			
		END

		IF @Rejected = 1
		BEGIN
			Update SupplierRestriction
			set MDSupplierRestrictionStatusID = (
												  Select MDSupplierRestrictionStatusID
												  From MDSupplierRestrictionStatus
												  Where EventCode = 'RESTRICTION_REJECTED'
												),
				MDAuthorizerRejectionReasonID = @ReasonForRejection
			Where SupplierRestrictionID = @SupplierRestrictionId

			----Insert restriction comment
			IF @Comment IS NOT NULL AND @Comment <> ''
			BEGIN
				INSERT INTO [dbo].[SupplierRestrictionComment]
					(CreatedDate, CreatedUserId, IsActive, Deleted, Comment, SupplierRestrictionID)
				Values(GETDATE(), @CreatedUserID, 1, 0, @Comment, @SupplierRestrictionId)
			END

		END

		IF @Revise = 1
		BEGIN
			Update SupplierRestriction
			set MDSupplierRestrictionStatusID = (
												  Select MDSupplierRestrictionStatusID
												  From MDSupplierRestrictionStatus
												  Where EventCode = 'REVISION'
												)
			Where SupplierRestrictionID = @SupplierRestrictionId

			----Insert restriction comment
			IF @Comment IS NOT NULL AND @Comment <> ''
			BEGIN
				INSERT INTO [dbo].[SupplierRestrictionComment]
					(CreatedDate, CreatedUserId, IsActive, Deleted, Comment, SupplierRestrictionID)
				Values(GETDATE(), @CreatedUserID, 1, 0, @Comment, @SupplierRestrictionId)
			END

		END

		------------Insert into log-------------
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
				   --,[EditUserID]
				   --,[EditDate]
				   ,[IsActive]
				   ,[Deleted]
				   ,[SupplierNumber]
				   ,[MDSupplierRestrictionTypeID]
				   ,[IdentificationNumber]
				   ,[IDTypeId]
				   ,[MDSupplierRestrictionRejectionReasonID]
				   ,AuthorisedBy
				   ,AuthorisedDate
				   ,LogCreatedDate
				   ,SupplierRestrictionID)
			SELECT
				GMCRefNumber,
				PeriodFrom,
				PeriodTo,
				DateInstruction,
				MDSupplierRestrictionStatusID,
				MDGovermentTypeID,
				CompanyIDNumber,
				LegalName,
				TradingName,
				SupplierType,
				SupplierSubType,
				@CreatedUserID,
				GETDATE(),
				1,
				0,
				SupplierNumber,
				MDSupplierRestrictionTypeID, --CONVERT(INT, @SelectedRestrictionType),
				IdentificationNumber,
				IDTypeId,
				MDSupplierRestrictionRejectionReasonID,
				AuthorisedBy,
				AuthorisedDate,
				GETDATE(),
				SupplierRestrictionID
			FROM SupplierRestriction
			WHERE SupplierRestrictionID = @SupplierRestrictionId

		COMMIT TRANSACTION;
END
GO

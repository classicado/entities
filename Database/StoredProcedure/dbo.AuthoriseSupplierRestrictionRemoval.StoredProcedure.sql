USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AuthoriseSupplierRestrictionRemoval]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[AuthoriseSupplierRestrictionRemoval]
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
		Declare @ConfirmSupplierRemove varchar;
		Declare @restrictionId int;
		Declare @RemovalEffectiveDate datetime;
		Declare @MDSupplierRestrictionStatusID int;
		Declare @SupplierNumber nvarchar(30);

		SELECT @DateFrom = PeriodFrom, @DateTo = PeriodTo , @RemovalEffectiveDate  = RemovalEffectiveDate , @SupplierNumber = SupplierNumber,
			   @ConfirmSupplierRemove = ConfirmSupplierRemoval, @MDSupplierRestrictionStatusID = MDSupplierRestrictionStatusID
		FROM SupplierRestriction
		WHERE SupplierRestrictionID = @SupplierRestrictionId		
		

		DECLARE @MasterSupplerID int = (SELECT TOP 1 MasterSupplierIdentificationID
												FROM MasterSupplierIdentification WHERE SupplierNumber = @SupplierNumber);

		-- Check if supplier exist
		IF @Approved = 1
		BEGIN	    
		       IF (@ConfirmSupplierRemove = 1)
				   BEGIN
							IF CAST(GETDATE() AS Date) >= CAST(@RemovalEffectiveDate AS Date) 
								BEGIN
												UPDATE SupplierRestriction
												set MDSupplierRestrictionStatusID = (
																SELECT TOP 1 MDSupplierRestrictionStatusID
																FROM  MDSupplierRestrictionStatus
																WHERE EventCode = 'REMOVED'
															),
												EditDate = GETDATE(),
												EditUserID = @CreatedUserID,
												AuthorisedBy =  @CreatedUserID,
												AuthorisedDate = GETDATE(),
												UploadData  = 2
												where SupplierRestrictionID = @SupplierRestrictionId

												EXEC [dbo].[RestrictRemoveSupplierAndDirector] @SupplierRestrictionId = @SupplierRestrictionId, 
																							   @UserId = @CreatedUserID, @IsActive = 0;

												UPDATE [dbo].[SupplierRestrictionDirector]  SET MDSupplierRestrictionStatusID  = (
																			  SELECT TOP 1 MDSupplierRestrictionStatusID
																			  From MDSupplierRestrictionStatus
																			  Where EventCode = 'REMOVED')
												WHERE SupplierRestrictionID = @SupplierRestrictionId 
												AND [dbo].[SupplierRestrictionDirector].RemoveRestriction = 1 
												AND CAST(GETDATE() AS Date) >= CAST(RemovalEffectiveDate AS Date) 

											

									

	

										
								END
						    ELSE 
							    BEGIN
									    UPDATE SupplierRestriction
										set MDSupplierRestrictionStatusID = (
																			  SELECT TOP 1 MDSupplierRestrictionStatusID
																			  From MDSupplierRestrictionStatus
																			  Where EventCode = 'REMOVAL_AUTHORISED'
																			),
											AuthorisedBy = @CreatedUserID,
											AuthorisedDate = GETDATE()
										Where SupplierRestrictionID = @SupplierRestrictionId	

																				
										UPDATE [dbo].[SupplierRestrictionDirector] SET MDSupplierRestrictionStatusID  = (
																			  SELECT TOP 1 MDSupplierRestrictionStatusID
																			  From MDSupplierRestrictionStatus
																			  Where EventCode = 'REMOVAL_AUTHORISED')
										WHERE SupplierRestrictionID = @SupplierRestrictionId AND [dbo].[SupplierRestrictionDirector].RemoveRestriction = 1 
										AND [dbo].[SupplierRestrictionDirector].MDSupplierRestrictionStatusID = 0

										------Insert restriction comment
										IF @Comment IS NOT NULL AND @Comment <> ''
											BEGIN
												INSERT INTO [dbo].[SupplierRestrictionComment]
													(CreatedDate, CreatedUserId, IsActive, Deleted, Comment, SupplierRestrictionID)
												Values(GETDATE(), @CreatedUserID, 1, 0, @Comment, @SupplierRestrictionId)
										END		
										
									    SET @MDSupplierRestrictionStatusID = (
																				SELECT TOP 1 MDSupplierRestrictionStatusID
																				From MDSupplierRestrictionStatus
																				Where EventCode = 'REMOVAL_AUTHORISED'
																			 )
								END

								 
								
				   END
			   ELSE
				   BEGIN

				      		UPDATE SupplierRestriction
							SET MDSupplierRestrictionStatusID = (
											SELECT MDSupplierRestrictionStatusID
											FROM MDSupplierRestrictionStatus
											WHERE EventCode = 'RESTRICTED'
										),
							EditDate = GETDATE(),
							EditUserID = @CreatedUserID,
							AuthorisedBy =  @CreatedUserID,
							AuthorisedDate = GETDATE(),
							UploadData = 2
							WHERE SupplierRestrictionID = @SupplierRestrictionId
															   
						   
						    EXEC [dbo].[RestrictRemoveSupplierAndDirector] @SupplierRestrictionId = @SupplierRestrictionId, 
																							       @UserId = @CreatedUserID, @IsActive = 0;

				    END
	    END



		IF @Rejected = 1
		BEGIN
		   

				UPDATE SupplierRestriction
				set MDSupplierRestrictionStatusID = (
														Select MDSupplierRestrictionStatusID
														From MDSupplierRestrictionStatus
														Where EventCode = 'RESTRICTED'
													),
				MDAuthorizerRejectionReasonID = @ReasonForRejection
				Where SupplierRestrictionID = @SupplierRestrictionId

				UPDATE [dbo].[SupplierRestrictionDirector] SET MDSupplierRestrictionStatusID  = (
																									SELECT TOP 1 MDSupplierRestrictionStatusID
																									From MDSupplierRestrictionStatus
																									Where EventCode = 'RESTRICTED'
																								)
				WHERE SupplierRestrictionID = @SupplierRestrictionId AND [dbo].[SupplierRestrictionDirector].RemoveRestriction = 1 
				AND [dbo].[SupplierRestrictionDirector].MDSupplierRestrictionStatusID = 10


				----Insert restriction comment
				IF @Comment IS NOT NULL AND @Comment <> ''
				BEGIN
					INSERT INTO [dbo].[SupplierRestrictionComment]
						(CreatedDate, CreatedUserId, IsActive, Deleted, Comment, SupplierRestrictionID)
					Values(GETDATE(), @CreatedUserID, 1, 0, @Comment, @SupplierRestrictionId)
				END

				SET @MDSupplierRestrictionStatusID = (
														SELECT TOP 1 MDSupplierRestrictionStatusID
														From MDSupplierRestrictionStatus
														Where EventCode = 'RESTRICTED'
													  )

		END 
		
		
		IF @Revise = 1
	    BEGIN

		
			
					Update SupplierRestriction
					set MDSupplierRestrictionStatusID = (
															Select MDSupplierRestrictionStatusID
															From MDSupplierRestrictionStatus
															Where EventCode = 'REMOVAL_REVISION'
														)
					Where SupplierRestrictionID = @SupplierRestrictionId

					----Insert restriction comment
					IF @Comment IS NOT NULL AND @Comment <> ''
					BEGIN
						INSERT INTO [dbo].[SupplierRestrictionComment]
							(CreatedDate, CreatedUserId, IsActive, Deleted, Comment, SupplierRestrictionID)
						Values(GETDATE(), @CreatedUserID, 1, 0, @Comment, @SupplierRestrictionId)
					END				

					SET @MDSupplierRestrictionStatusID = (
														Select MDSupplierRestrictionStatusID
														From MDSupplierRestrictionStatus
														Where EventCode = 'REMOVAL_REVISION'
													  )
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
							MDSupplierRestrictionTypeID,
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

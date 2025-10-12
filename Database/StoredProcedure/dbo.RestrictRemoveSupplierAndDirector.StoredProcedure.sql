USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RestrictRemoveSupplierAndDirector]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[RestrictRemoveSupplierAndDirector] 
	 @SupplierRestrictionId int
	,@UserId int 
	,@IsActive int 
AS
BEGIN
        SET NOCOUNT ON;	


		DECLARE @MDRestrictTypeID int = 0;
		DECLARE @CountDirector int  = 0;
		DECLARE @CountSuppler  int  = 0;
		
	    DECLARE @LegalName nvarchar(500)  = '';
		DECLARE @Name nvarchar(200)  = '';
		DECLARE @Code nvarchar(5)  = '';
		DECLARE @IdentityNumber nvarchar(50)  ='';
		DECLARE @Reason nvarchar(500)  ='';
		DECLARE @PeriodFrom  datetime  = null;
		DECLARE @PeriodTo  datetime  = null;
		DECLARE @RestrictionOos nvarchar(200)  = '';
		DECLARE @RegistrationNumber nvarchar(50)  ='';
		DECLARE @RemoveReason nvarchar(max)  = '';
		
		
	
		---Manual Restriction for the supplier
        SET @MDRestrictTypeID  = (SELECT MDSupplierRestrictionStatusID FROM SupplierRestriction  WHERE SupplierRestrictionID = @SupplierRestrictionId)

		SET @CountSuppler   = (SELECT COUNT(*) FROM MDRestrictedSuppliers WHERE IdentificationNumber = (SELECT TOP 1 IdentificationNumber FROM SupplierRestriction 
																							WHERE SupplierRestrictionID = @SupplierRestrictionId))

		SELECT   
				 @LegalName = y.LegalName
				,@Code = y.SupplierRestrictionID
				,@PeriodFrom = y.PeriodFrom
				,@PeriodTo = y.PeriodTo
				,@RestrictionOos = gt.[Name]
				,@Reason = t.Name
				,@RegistrationNumber = y.[IdentificationNumber]		
		FROM SupplierRestriction y WITH (NOLOCK)
		INNER JOIN MDGovernmentType gt WITH (NOLOCK) on gt.GovernmentTypeID = y.MDGovermentTypeID
		INNER JOIN MDSupplierRestrictionRejectionReason t WITH (NOLOCK) 
					ON t.MDSupplierRestrictionRejectionReasonID = y.MDSupplierRestrictionRejectionReasonID AND y.SupplierRestrictionID = @SupplierRestrictionId


		IF (@IsActive = 1) 
				BEGIN 

									

								IF @CountSuppler > 0
								BEGIN
								    
									        UPDATE MDRestrictedSuppliers 
										    SET     PeriodFrom = @PeriodFrom
												   ,PeriodTo = @PeriodTo
												   ,IsActive = 1
												   ,EditDate = GETDATE()
												   ,Reason = @Reason
												   ,AuthorisedBy = @RestrictionOos WHERE IdentificationNumber =  @RegistrationNumber;

								END 
									ELSE
								BEGIN

								
				
		    									----Apply restriction----
										INSERT INTO [dbo].[MDRestrictedSuppliers]
											   ([Name]
											   ,[Code]
											   ,[IdentificationNumber]
											   ,[Reason]
											   ,[PeriodFrom]
											   ,[PeriodTo]
											   ,[AuthorisedBy]
											   ,[IsActive]
											   ,[EffectiveDate])
												VALUES ( @LegalName,@Code,@RegistrationNumber, @Reason, @PeriodFrom, @PeriodTo, @RestrictionOos, 1, GETDATE())
											
								END							
		
								DECLARE director_cursor CURSOR FOR   
								SELECT PersonIDNumber , LastName + ',  ' + FirstName FROM SupplierRestrictionDirector WITH (NOLOCK) WHERE SupplierRestrictionID = @SupplierRestrictionId  

								OPEN director_cursor  
  
								FETCH NEXT FROM director_cursor   
								INTO @IdentityNumber  , @LegalName
  
								WHILE @@FETCH_STATUS = 0  
								BEGIN  
			
									-- Declare an inner cursor based     
									-- on vendor_id from the outer cursor.  
									SET @CountDirector  = (SELECT COUNT(*) FROM MDRestrictedSuppliers WHERE IdentificationNumber = @IdentityNumber)

									IF @CountDirector > 0
												BEGIN

													    --select @IdentityNumber
													    UPDATE MDRestrictedSuppliers 
														SET     PeriodFrom = @PeriodFrom
															   ,PeriodTo = @PeriodTo
															   ,IsActive = 1
															   ,EditDate = GETDATE()
															   ,Reason = @Reason
															   ,AuthorisedBy = @RestrictionOos WHERE IdentificationNumber =  @IdentityNumber;

												END 
										ELSE
												BEGIN
		    										   ----Apply restriction----
													   INSERT INTO [dbo].[MDRestrictedSuppliers]
														   ([Name]
														   ,[Code]
														   ,[IdentificationNumber]
														   ,[Reason]
														   ,[PeriodFrom]
														   ,[PeriodTo]
														   ,[AuthorisedBy]
														   ,[IsActive]
														   ,[EffectiveDate])
														   VALUES ( @LegalName,@Code,@IdentityNumber, @Reason, @PeriodFrom, @PeriodTo, @RestrictionOos, 1, GETDATE())
												END
			
				

									FETCH NEXT FROM director_cursor   
									INTO @IdentityNumber  , @LegalName
								END   
								CLOSE director_cursor;  
								DEALLOCATE director_cursor;  

						END
		ELSE IF  (@IsActive = 3) 
			 BEGIN	 
					
								DECLARE director_cursor_ CURSOR FOR   

								SELECT PersonIDNumber , LastName + ',  ' + FirstName
								FROM SupplierRestrictionDirector WITH (NOLOCK) WHERE SupplierRestrictionID = @SupplierRestrictionId 
										AND MDSupplierRestrictionStatusID = 9 
										AND CAST(GETDATE() AS DATE) >= CAST(RemovalEffectiveDate AS DATE);


							

								OPEN director_cursor_  
  
								FETCH NEXT FROM director_cursor_   
								INTO @IdentityNumber  , @LegalName
  
								WHILE @@FETCH_STATUS = 0  
								BEGIN  

											SELECT @RemoveReason = (CASE WHEN (p.Reason IS NULL) THEN 'Restriction - Expired' ELSE p.Reason END)
												FROM SupplierRestriction x 						
												INNER JOIN SupplierRestrictionDirector y WITH (NOLOCK) ON x.SupplierRestrictionID  = y.SupplierRestrictionID 
												INNER JOIN MDSupplierRestrictionRemovalReason p WITH (NOLOCK) ON p.MDSupplierRestrictionRemovalReasonID = y.RemovalReasonID
													AND y.SupplierRestrictionID = @SupplierRestrictionId AND y.PersonIDNumber = @IdentityNumber
												INNER JOIN MDGovernmentType gt WITH (NOLOCK) on gt.GovernmentTypeID = x.MDGovermentTypeID				
			
							
											SET @CountDirector  = (SELECT COUNT(*) FROM MDRestrictedSuppliers WHERE IdentificationNumber = @IdentityNumber);

											IF @CountDirector > 0
												BEGIN	
												 UPDATE MDRestrictedSuppliers 
														SET     PeriodFrom = @PeriodFrom
															   ,PeriodTo = @PeriodTo
															   ,IsActive = 0
															   ,EditDate = GETDATE()															  
															   ,AuthorisedBy = @RestrictionOos
															   ,[RemoveReason] = @RemoveReason WHERE IdentificationNumber =  @IdentityNumber;
															
												END 
											ELSE
												BEGIN
		    											----Apply restriction----
														INSERT INTO [dbo].[MDRestrictedSuppliers]
															([Name]
															,[Code]
															,[IdentificationNumber]
															,[Reason]
															,[PeriodFrom]
															,[PeriodTo]
															,[AuthorisedBy]
															,[IsActive]
															,[EffectiveDate]
															,[RemoveReason])
															SELECT @LegalName,@Code,@IdentityNumber, @Reason, @PeriodFrom, @PeriodTo, @RestrictionOos, 0, GETDATE(), @RemoveReason
										
												END

												--Update the director removal
												UPDATE SupplierRestrictionDirector SET MDSupplierRestrictionStatusID = (
															SELECT MDSupplierRestrictionStatusID
															FROM MDSupplierRestrictionStatus
															WHERE EventCode = 'REMOVED'
														) 
												WHERE SupplierRestrictionID = @SupplierRestrictionId AND PersonIDNumber = @IdentityNumber;

									FETCH NEXT FROM director_cursor_   
									INTO @IdentityNumber  , @LegalName
								END   
								CLOSE director_cursor_;  
								DEALLOCATE director_cursor_;  
												
								

			 END
		ELSE
				BEGIN

					        DECLARE @RemoveSupplier int = (SELECT ConfirmSupplierRemoval FROM SupplierRestriction  WHERE SupplierRestrictionID = @SupplierRestrictionId);


							SELECT @RemoveReason = (CASE WHEN (p.Reason IS NULL) THEN 'Restriction - Expired' ELSE p.Reason END)
						    FROM SupplierRestriction x 						
										INNER JOIN MDSupplierRestrictionRemovalReason p WITH (NOLOCK) ON p.MDSupplierRestrictionRemovalReasonID = x.MDSupplierRestrictionRemovalReasonID
					     				AND x.SupplierRestrictionID = @SupplierRestrictionId
										INNER JOIN MDGovernmentType gt WITH (NOLOCK) on gt.GovernmentTypeID = x.MDGovermentTypeID	

							IF @RemoveSupplier = 1 
								BEGIN 
											IF @CountSuppler > 0
												BEGIN

														UPDATE MDRestrictedSuppliers 
														SET     PeriodFrom = @PeriodFrom
															   ,PeriodTo = @PeriodTo
															   ,IsActive = 0
															   ,EditDate = GETDATE()															  
															   ,AuthorisedBy = @RestrictionOos
															   ,[RemoveReason] = @RemoveReason WHERE IdentificationNumber =  @RegistrationNumber;
														
												END 
											ELSE
												BEGIN
		    												----Apply restriction----
														INSERT INTO [dbo].[MDRestrictedSuppliers]
																	([Name]
																	,[Code]
																	,[IdentificationNumber]
																	,[Reason]
																	,[PeriodFrom]
																	,[PeriodTo]
																	,[AuthorisedBy]
																	,[IsActive]
																	,[EffectiveDate]
																	,[RemoveReason])
																	 SELECT @LegalName,@Code,@RegistrationNumber, @Reason, @PeriodFrom, @PeriodTo, @RestrictionOos, 0, GETDATE(), @RemoveReason
												END							
								END 


				
								DECLARE director_cursor_ CURSOR FOR   
								SELECT PersonIDNumber, LastName + ',  ' + FirstName  FROM SupplierRestrictionDirector WHERE SupplierRestrictionID = @SupplierRestrictionId 
								AND MDSupplierRestrictionStatusID <> 10 AND RemoveRestriction = 1
								AND CAST(GETDATE() AS DATE) >= CAST(RemovalEffectiveDate AS DATE);

							

								OPEN director_cursor_  
  
								FETCH NEXT FROM director_cursor_   
								INTO @IdentityNumber  , @LegalName 
								
							
  
								WHILE @@FETCH_STATUS = 0  
								BEGIN  

											SELECT @RemoveReason = (CASE WHEN (p.Reason IS NULL) THEN 'Restriction - Expired' ELSE p.Reason END)
											FROM SupplierRestriction x 						
											INNER JOIN SupplierRestrictionDirector y WITH (NOLOCK) ON x.SupplierRestrictionID  = y.SupplierRestrictionID 
											INNER JOIN MDSupplierRestrictionRemovalReason p WITH (NOLOCK) ON p.MDSupplierRestrictionRemovalReasonID = y.RemovalReasonID
											AND y.SupplierRestrictionID = @SupplierRestrictionId AND y.PersonIDNumber = @IdentityNumber
											INNER JOIN MDGovernmentType gt WITH (NOLOCK) on gt.GovernmentTypeID = x.MDGovermentTypeID				
			
											-- Declare an inner cursor based     
											-- on vendor_id from the outer cursor.  
											SET @CountDirector  = (SELECT COUNT(*) FROM MDRestrictedSuppliers WHERE IdentificationNumber = @IdentityNumber);

											IF @CountDirector > 0
												BEGIN

													--select @IdentityNumber
														UPDATE MDRestrictedSuppliers 
														SET   PeriodFrom = @PeriodFrom
															 ,PeriodTo = @PeriodTo
														     ,IsActive = 0
														     ,EditDate = GETDATE()
															,[AuthorisedBy] = @RestrictionOos
															,[RemoveReason] = @RemoveReason
														FROM MDRestrictedSuppliers  WHERE IdentificationNumber = @IdentityNumber
																						
												END 
											ELSE
												BEGIN
		    											----Apply restriction----
														INSERT INTO [dbo].[MDRestrictedSuppliers]
															([Name]
															,[Code]
															,[IdentificationNumber]
															,[Reason]
															,[PeriodFrom]
															,[PeriodTo]
															,[AuthorisedBy]
															,[IsActive]
															,[EffectiveDate]
															,[RemoveReason])
															SELECT @LegalName, @Code, @IdentityNumber, @Reason, @PeriodFrom, @PeriodTo, @RestrictionOos, 0, GETDATE(),@RemoveReason
												END

												--Update the director removal
												UPDATE SupplierRestrictionDirector SET MDSupplierRestrictionStatusID = (
															SELECT MDSupplierRestrictionStatusID
															FROM MDSupplierRestrictionStatus
															WHERE EventCode = 'REMOVED'
														) 
												WHERE SupplierRestrictionID = @SupplierRestrictionId AND PersonIDNumber = @IdentityNumber;

									FETCH NEXT FROM director_cursor_   
									INTO @IdentityNumber  , @LegalName
								END   
								CLOSE director_cursor_;  
								DEALLOCATE director_cursor_;  

						
								DECLARE director_cursor_A CURSOR FOR   
								SELECT PersonIDNumber FROM SupplierRestrictionDirector WHERE SupplierRestrictionID = @SupplierRestrictionId 
								AND RemoveRestriction = 1 
								AND MDSupplierRestrictionStatusID <> 10 
								AND CAST(GETDATE() AS DATE) < CAST(RemovalEffectiveDate AS DATE);

								OPEN director_cursor_A  
  
								FETCH NEXT FROM director_cursor_A 
								INTO @IdentityNumber 
  
								WHILE @@FETCH_STATUS = 0  
								BEGIN  
									--Update the director removal
									UPDATE SupplierRestrictionDirector SET MDSupplierRestrictionStatusID = (
												SELECT MDSupplierRestrictionStatusID
												FROM MDSupplierRestrictionStatus
												WHERE EventCode = 'REMOVAL_AUTHORISED'
											) 
									WHERE SupplierRestrictionID = @SupplierRestrictionId AND PersonIDNumber = @IdentityNumber;

									FETCH NEXT FROM director_cursor_A   
									INTO @IdentityNumber  
								END   
								CLOSE director_cursor_A;  
								DEALLOCATE director_cursor_A;  
					  END 
END
GO

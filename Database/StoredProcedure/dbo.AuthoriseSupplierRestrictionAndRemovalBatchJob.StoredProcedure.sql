USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AuthoriseSupplierRestrictionAndRemovalBatchJob]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[AuthoriseSupplierRestrictionAndRemovalBatchJob]

AS
BEGIN
    SET NOCOUNT ON;

		--BEGIN TRANSACTION;


		DECLARE @SupplierRestrictionID int = 0;
		DECLARE @MDSupplierRestrictionStatusID int;
		---RESTRICT SUPPLIERS AND THE DIRECTORS
		SELECT  
				ROW_NUMBER() OVER(ORDER BY sr.SupplierRestrictionID) as rowNumber,
				sr.SupplierRestrictionID, 
				sr.LegalName
		INTO #SupRestriction
		FROM SupplierRestriction sr
		INNER JOIN  MDSupplierRestrictionStatus srs on srs.MDSupplierRestrictionStatusID = sr.MDSupplierRestrictionStatusID
		WHERE srs.EventCode = 'RESTRICTION_AUTHORISED'
		AND
   		DATEDIFF(d,sr.PeriodFrom
		, GETDATE()) >= 0;


	    DECLARE  @index int =0, @max int
		SET  @max = (select max(rowNumber) from #SupRestriction)

		WHILE (@index < @max)
				BEGIN
					SET @index = @index + 1

						SELECT @SupplierRestrictionID = SupplierRestrictionID  FROM #SupRestriction WHERE rowNumber = @index

						UPDATE SupplierRestriction
						SET MDSupplierRestrictionStatusID = (
															  SELECT MDSupplierRestrictionStatusID
															  FROM MDSupplierRestrictionStatus
															  WHERE EventCode = 'RESTRICTED'
															),
						AuthorisedBy = (SELECT TOP 1 UserID  FROM ContactDetails WHERE Email ='csd.reverifybatch@treasury.gov.za'),
						AuthorisedDate = GETDATE(),
						UploadData = 1
						WHERE SupplierRestrictionID = @SupplierRestrictionID;


						DECLARE @MDRestrictionNumber int = 0;

						DECLARE @UserID_ int = (SELECT TOP 1 UserID  from ContactDetails where Email ='csd.reverifybatch@treasury.gov.za')
											   
						SELECT @MDRestrictionNumber = x.RestrictedSupplierID FROM MDRestrictedSuppliers x INNER JOIN SupplierRestriction y 
						ON x.IdentificationNumber = y.IdentificationNumber AND y.SupplierRestrictionID = @SupplierRestrictionID;

						EXEC [dbo].[RestrictRemoveSupplierAndDirector] @SupplierRestrictionId = @SupplierRestrictionID, 
																						  @UserId = @UserID_, @IsActive = 1;

					    SET @MDSupplierRestrictionStatusID = (
														Select MDSupplierRestrictionStatusID
														From MDSupplierRestrictionStatus
														Where EventCode = 'RESTRICTED'
													  )

													   ------------Insert into log-------------
					    INSERT INTO [dbo].[SupplierRestrictionLog]
										([GMCRefNumber]
										,[PeriodFrom]
										,[PeriodTo]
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
										@MDSupplierRestrictionStatusID,
										MDGovermentTypeID,
										CompanyIDNumber,
										LegalName,
										TradingName,
										SupplierType,
										SupplierSubType,
										(SELECT TOP 1 UserID  FROM ContactDetails WHERE Email ='csd.reverifybatch@treasury.gov.za'),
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
				END 
		

		DROP TABLE  #SupRestriction
			   

	   ---REMOVE RESTRICTION ON THE SUPPLIERS AND THE DIRECTORS

	    SET @SupplierRestrictionID  = 0;
		SELECT  
				ROW_NUMBER() OVER(ORDER BY sr.SupplierRestrictionID) as rowNumber,
				sr.SupplierRestrictionID, 
				sr.LegalName
		INTO #RemovalRestriction
		FROM SupplierRestriction sr		
		INNER JOIN  MDSupplierRestrictionStatus srs on srs.MDSupplierRestrictionStatusID = sr.MDSupplierRestrictionStatusID
		WHERE srs.EventCode = 'REMOVAL_AUTHORISED' AND sr.ConfirmSupplierRemoval = 1 
		AND DATEDIFF(d, sr.RemovalEffectiveDate, GETDATE()) >= 0;

		DECLARE  @indexR int =0, @maxR int
		SET  @maxR = (select max(rowNumber) from #RemovalRestriction)

		WHILE (@indexR < @maxR)
				BEGIN
					SET @indexR = @indexR + 1

					SELECT @SupplierRestrictionID = SupplierRestrictionID  FROM #RemovalRestriction WHERE rowNumber = @indexR

					UPDATE SupplierRestriction
					SET MDSupplierRestrictionStatusID = (
															SELECT MDSupplierRestrictionStatusID
															FROM MDSupplierRestrictionStatus
															WHERE EventCode = 'REMOVED'
														),
					AuthorisedBy = (select UserID  from ContactDetails where Email ='csd.reverifybatch@treasury.gov.za'),
					AuthorisedDate = GETDATE(),
					UploadData = 2
					WHERE SupplierRestrictionID = @SupplierRestrictionID;

					EXEC [dbo].[RestrictRemoveSupplierAndDirector] @SupplierRestrictionId = @SupplierRestrictionID, 
											@UserId = @UserID_, @IsActive = 0;

				    SET @MDSupplierRestrictionStatusID = (
															Select MDSupplierRestrictionStatusID
															From MDSupplierRestrictionStatus
															Where EventCode = 'REMOVED'
														 )

				    ------------Insert into log-------------
					INSERT INTO [dbo].[SupplierRestrictionLog]
										([GMCRefNumber]
										,[PeriodFrom]
										,[PeriodTo]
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
										@MDSupplierRestrictionStatusID,
										MDGovermentTypeID,
										CompanyIDNumber,
										LegalName,
										TradingName,
										SupplierType,
										SupplierSubType,
										(SELECT TOP 1 UserID  FROM ContactDetails WHERE Email ='csd.reverifybatch@treasury.gov.za'),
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

			    END
		

		DROP TABLE #RemovalRestriction

		SET @SupplierRestrictionID  = 0


		---REMOVE RESTRICTION ONLY ON THE DIRECTORS
		SELECT  
				ROW_NUMBER() OVER(ORDER BY sr.SupplierRestrictionID) as rowNumber,
				sr.SupplierRestrictionID, 
				sr.LegalName
		INTO #RemovalDirRestriction
		FROM SupplierRestriction sr		
		INNER JOIN  MDSupplierRestrictionStatus srs ON srs.MDSupplierRestrictionStatusID = sr.MDSupplierRestrictionStatusID
		INNER JOIN SupplierRestrictionDirector srd ON srd.SupplierRestrictionID = sr.SupplierRestrictionID
		WHERE sr.ConfirmSupplierRemoval = 0
		AND srd.MDSupplierRestrictionStatusID = (
												SELECT TOP 1 MDSupplierRestrictionStatusID
												FROM MDSupplierRestrictionStatus
												WHERE EventCode = 'REMOVAL_AUTHORISED'
												) 
		AND DATEDIFF(d,  CAST(srd.[RemovalEffectiveDate] AS DATE) , CAST(GETDATE() AS DATE)) >= 0;


		DECLARE  @indexD int =0, @maxD int
		SET  @maxD = (select max(rowNumber) from #RemovalDirRestriction)

		WHILE (@indexD < @maxD)
			BEGIN
					SET @indexD = @indexD + 1

					SELECT @SupplierRestrictionID = SupplierRestrictionID  FROM #RemovalDirRestriction WHERE rowNumber = @indexD

					EXEC [dbo].[RestrictRemoveSupplierAndDirector] @SupplierRestrictionId = @SupplierRestrictionID, 
											@UserId = @UserID_, @IsActive = 3;

					--UPDATE [dbo].[MDRestrictedSuppliers] SET IsActive = 0							
					--			FROM SupplierRestriction x 
					--			INNER JOIN SupplierRestrictionDirector y ON x.SupplierRestrictionID = y.SupplierRestrictionID
					--			INNER JOIN [dbo].[MDRestrictedSuppliers] z ON z.IdentificationNumber = y.PersonIDNumber
			END
		

		DROP TABLE #RemovalDirRestriction		


	   ---EXPIRE AND LIFT RESTRICTION ON SUPPLIERS AND THE DIRECTORS
		SELECT  
				ROW_NUMBER() OVER(ORDER BY sr.SupplierRestrictionID) as rowNumber,
				sr.SupplierRestrictionID, 
				sr.LegalName
		INTO #ExpireRestriction
		FROM SupplierRestriction sr
		INNER JOIN  MDSupplierRestrictionStatus srs on srs.MDSupplierRestrictionStatusID = sr.MDSupplierRestrictionStatusID
		WHERE cast(GETDATE() as date) > cast(PeriodTo as date)
		AND sr.MDSupplierRestrictionStatusID <> (select MDSupplierRestrictionStatusID
										from MDSupplierRestrictionStatus 
										where EventCode = 'EXPIRED')
		AND sr.MDSupplierRestrictionStatusID = (select MDSupplierRestrictionStatusID
										from MDSupplierRestrictionStatus 
										where EventCode = 'RESTRICTED')


	    DECLARE  @indexE int = 0, @maxE int
		SET  @maxE = (select max(rowNumber) from #ExpireRestriction)

		WHILE (@indexE < @maxE)
				BEGIN
					    SET @indexE = @indexE + 1

						SELECT @SupplierRestrictionID = SupplierRestrictionID  FROM #ExpireRestriction WHERE rowNumber = @indexE

						UPDATE SupplierRestriction
						SET MDSupplierRestrictionStatusID = (
															  SELECT MDSupplierRestrictionStatusID
															  FROM MDSupplierRestrictionStatus
															  WHERE EventCode = 'EXPIRED'
															),
						AuthorisedBy = (SELECT TOP 1 UserID  FROM ContactDetails WHERE Email ='csd.reverifybatch@treasury.gov.za'),
						AuthorisedDate = GETDATE(),
						UploadData = 3
						WHERE SupplierRestrictionID = @SupplierRestrictionID;


						DECLARE @MDRestrictionNumberE int = 0;

						DECLARE @UserIDe_ int = (SELECT TOP 1 UserID  from ContactDetails where Email ='csd.reverifybatch@treasury.gov.za')
											   
						SELECT @MDRestrictionNumberE = x.RestrictedSupplierID FROM MDRestrictedSuppliers x INNER JOIN SupplierRestriction y 
						ON x.IdentificationNumber = y.IdentificationNumber AND y.SupplierRestrictionID = @SupplierRestrictionID;


						--Lift the restriction on the supplier and the directors
						EXEC [dbo].[RestrictRemoveSupplierAndDirector] @SupplierRestrictionId = @SupplierRestrictionID, 
																								@UserId = @UserIDe_, @IsActive = 0;

					    SET @MDSupplierRestrictionStatusID = (
														Select MDSupplierRestrictionStatusID
														From MDSupplierRestrictionStatus
														Where EventCode = 'EXPIRED'
													  )

													   ------------Insert into log-------------
					    INSERT INTO [dbo].[SupplierRestrictionLog]
										([GMCRefNumber]
										,[PeriodFrom]
										,[PeriodTo]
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
										@MDSupplierRestrictionStatusID,
										MDGovermentTypeID,
										CompanyIDNumber,
										LegalName,
										TradingName,
										SupplierType,
										SupplierSubType,
										(SELECT TOP 1 UserID  FROM ContactDetails WHERE Email ='csd.reverifybatch@treasury.gov.za'),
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
				END 
		

		DROP TABLE  #ExpireRestriction




		-- This section will cater for all expired or removed
		SELECT  
				ROW_NUMBER() OVER(ORDER BY sr.RestrictedSupplierID) as rowNumber,
				sr.RestrictedSupplierID, 
				sr.Name
		INTO #MDRestriction
		FROM MDRestrictedSuppliers sr
		WHERE (CAST(GETDATE() AS DATE) > CAST(PeriodTo AS DATE) AND sr.IsActive = 1)
			
	    DECLARE  @indexMD int = 0, @maxMD int
		SET  @maxMD = (select max(rowNumber) from #MDRestriction)

		WHILE (@indexMD < @maxMD)
				BEGIN
						SET @indexMD = @indexMD + 1

						SELECT @SupplierRestrictionID =  (SELECT TOP 1 SupplierRestrictionID  FROM SupplierRestriction)

						UPDATE SupplierRestriction  SET UploadData = 3
						WHERE SupplierRestrictionID = @SupplierRestrictionID;

						UPDATE MDRestrictedSuppliers SET IsActive = 0 , EditDate = Getdate()						
						WHERE RestrictedSupplierID = (SELECT TOP 1 RestrictedSupplierID  FROM #MDRestriction WHERE rowNumber = @indexMD)
			   END 

		--COMMIT TRANSACTION;
END
GO

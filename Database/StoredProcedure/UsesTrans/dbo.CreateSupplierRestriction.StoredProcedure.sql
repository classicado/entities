USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[CreateSupplierRestriction]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Phumudzo Mamphaga
-- Create date: 2022-08-31
-- Description:	Create supplier restriction
-- Usage:		EXEC [dbo].[CreateSupplierRestriction]
-- =============================================
CREATE PROCEDURE [dbo].[CreateSupplierRestriction]
    @GMCRefNumber VARCHAR(500)
   ,@SelectedRestrictionType VARCHAR(500)
   ,@SelectedRestrictionReason VARCHAR(500)
   ,@PerriodFrom DATETIME
   ,@PerriodTo DATETIME
   ,@DateInstruction DATETIME
   ,@SelectedRestrictingOoS VARCHAR(500)
   ,@Comments VARCHAR(MAX)
   ,@SupplierNumber VARCHAR(500)
   ,@DirectorsIDList  VARCHAR(500)
   ,@CreatedUserID int
   ,@AuthorisationSubmited bit
   ,@NotificationEmails VARCHAR(MAX)
AS
BEGIN
    SET NOCOUNT ON;

		BEGIN TRANSACTION;
			
			Declare @restrictionId int;

			INSERT INTO [dbo].[SupplierRestriction]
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
				   ,[MDSupplierRestrictionRejectionReasonID])
			SELECT
				@GMCRefNumber,
				@PerriodFrom,
				@PerriodTo,
				@DateInstruction,
				CASE WHEN @AuthorisationSubmited = 1
					 THEN (select top 1 MDSupplierRestrictionStatusID from MDSupplierRestrictionStatus where EventCode = 'RESTRICTION_AWAITING')
					ELSE (select top 1 MDSupplierRestrictionStatusID from MDSupplierRestrictionStatus where EventCode = 'RESTRICTION_CREATED') END AS [Status],
				CONVERT(INT, @SelectedRestrictingOoS),
				null,
				msd.LegalName,
				msd.TradingName,
				sc.Name as SupplierType,
				ssc.Name as SupplierSubType,
				@CreatedUserID,
				GETDATE(),
				1,
				0,
				@SupplierNumber,
				CONVERT(INT, @SelectedRestrictionType),
				CASE    
					WHEN msd.idtypeid = 1	THEN msd.SAIDNumber
					WHEN msd.idtypeid =2	THEN msd.ForeignIDNumber
					WHEN msd.idtypeid =3	THEN msd.ForeignPassportNumber
					WHEN msd.idtypeid =4	THEN msd.SACompanyNumber
					WHEN msd.idtypeid =5	THEN msd.ForeignCompanyRegistrationNumber
					WHEN msd.idtypeid =6	THEN msd.InternationalSecuritiesIdentificationNumber
					WHEN msd.idtypeid =7	THEN msd.SATrustRegistrationNumber
					WHEN msd.idtypeid =8	THEN msd.ForeignTrustRegistrationNumber
					WHEN msd.idtypeid =9	THEN msd.WorkPermitNumber
					WHEN msd.idtypeid =11	THEN msd.NonProfitOrganisationNumber
					ELSE msd.SAIDNumber 
				END as IdentificationNumber,
				msd.idtypeid,
				@SelectedRestrictionReason
			FROM 
				[MasterSupplierIdentification] msi WITH(NOLOCK)
				INNER JOIN MDSupplierState SS  WITH(NOLOCK) ON SS.SupplierStateID = msi.SupplierStateID
				INNER JOIN [MasterSupplierDetail] msd WITH(NOLOCK) ON msd.[MasterSupplierIdentificationID] = msi.[MasterSupplierIdentificationID]
				INNER JOIN MDSupplierClassification sc on sc.SupplierClassificationID = msd.SupplierClassificationID
				--INNER JOIN MDGovernmentType gt on gt.GovernmentTypeID = msd.GovernmentTypeID
				INNER JOIN MDIDType id on id.IDTypeID = msd.IDTypeID
				LEFT JOIN [dbo].[MDSupplierSubClassification] ssc on ssc.SupplierSubClassificationID = msd.SupplierSubClassificationID
			WHERE msi.SupplierNumber = @supplierNumber

			SELECT  @restrictionId = SCOPE_IDENTITY()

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
				   --,[EditUserID]
				   --,[EditDate]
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
				CASE WHEN @AuthorisationSubmited = 1
					 THEN (select top 1 MDSupplierRestrictionStatusID from MDSupplierRestrictionStatus where EventCode = 'RESTRICTION_AWAITING')
					ELSE (select top 1 MDSupplierRestrictionStatusID from MDSupplierRestrictionStatus where EventCode = 'RESTRICTION_CREATED') END AS [Status],
				CONVERT(INT, @SelectedRestrictingOoS),
				null,
				LegalName,
				TradingName,
				SupplierType,
				SupplierSubType,
				@CreatedUserID,
				GETDATE(),
				1,
				0,
				@SupplierNumber,
				CONVERT(INT, @SelectedRestrictionType),
				IdentificationNumber,
				IDTypeId,
				@SelectedRestrictionReason
				,SupplierRestrictionID
			FROM [dbo].[SupplierRestriction]
			where SupplierRestrictionID = @restrictionId

				----Insert Restricted directors
				INSERT INTO [dbo].[SupplierRestrictionDirector]
					([PersonIDNumber]
				   ,[IDTypeID]
				   ,[FirstName]
				   ,[LastName]
				   ,[SupplierRestrictionID]
				   ,[Deleted]
				   ,[IsActive]
				   ,[EditDate]
				   ,[EditUserID]
				   ,[CreatedUserID]
				   ,[CreatedDate]
				   ,[MasterOwnerShipID], [MDSupplierRestrictionStatusID])
			Select 
				CASE    
					WHEN IDTypeID = 1	THEN SAIDNumber
					WHEN IDTypeID =2	THEN ForeignIDNumber
					WHEN IDTypeID =3	THEN ForeignPassportNumber
					ELSE SAIDNumber 
				END as PersonIDNumber,
				IDTypeID,
				Name,
				Surname,
				@restrictionId,
				0,
				1,
				null,
				null,
				@CreatedUserID,
				GETDATE(),
				m.MasterOwnershipID, 0
			from [dbo].[MasterOwnership] m
			Where MasterOwnerShipID IN (Select Item from dbo.SplitString( @DirectorsIDList, ',') )

				----Insert restriction comment
				IF @Comments IS NOT NULL AND @Comments <> ''
				BEGIN
					INSERT INTO [dbo].[SupplierRestrictionComment]
						(CreatedDate, CreatedUserId, IsActive, Deleted, Comment, SupplierRestrictionID)
					Values(GETDATE(), @CreatedUserID, 1, 0, @Comments, @restrictionId)
				END

		COMMIT TRANSACTION;

		  --Update Notification Emails 
	    DELETE FROM SupplierRestrictionEmails WHERE SupplierRetrictionID = @restrictionId;

		INSERT INTO [dbo].[SupplierRestrictionEmails]
           ([SupplierRetrictionID]
           ,[EmailAddress]) SELECT @restrictionId, Item from dbo.SplitString(@NotificationEmails, '|') 

           select Top 1 SupplierRestrictionID from [dbo].[SupplierRestriction] where SupplierRestrictionID = @restrictionId
END
GO

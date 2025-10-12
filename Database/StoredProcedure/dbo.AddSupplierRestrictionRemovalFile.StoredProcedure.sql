USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddSupplierRestrictionRemovalFile]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[AddSupplierRestrictionRemovalFile]
(
    @SupplierRestrictionID int,
    @FileSize int,
    @FileURL varchar(max),
    @CreatedUserID int,
	@ConfirmSupplierRemoval bit,
	@AuthorisationSubmited bit)
AS
BEGIN
	SET NOCOUNT ON;

	
		BEGIN TRANSACTION;

	IF @FileSize > 0
	BEGIN
	 INSERT INTO [dbo].[SupplierRestrictionFile]
           ([CreatedUserId]
           ,[CreatedDate]
           ,[IsActive]
           ,[Deleted]
           ,[FileSize]
           ,[FileURL]
           ,[SupplierRestrictionID]
		   ,[CategoryID])
     VALUES
           (@CreatedUserID
           ,GETDATE()
           ,1
           ,0
           ,@FileSize
           ,@FileURL
           ,@SupplierRestrictionID,2)
				
	----Update supplier restriction
	update SupplierRestriction
	set EditDate = GETDATE(),
		EditUserID = @CreatedUserID
	where SupplierRestrictionID = @SupplierRestrictionId

	----Update supplier restriction log
	Declare @logId int;
	select top 1  @logId = SupplierRestrictionID from SupplierRestrictionLog
	where SupplierRestrictionID = (select top 1 SupplierRestrictionID from SupplierRestriction where SupplierRestrictionID = @SupplierRestrictionID) 
	order by LogCreatedDate desc

	END

	IF (@AuthorisationSubmited = 0)
	BEGIN
	   
			UPDATE [dbo].[SupplierRestriction]
			Set EditDate = GETDATE(),
			EditUserID = CreatedUserID,
			ConfirmSupplierRemoval = @ConfirmSupplierRemoval,
			MDSupplierRestrictionStatusID = (CASE 
											WHEN MDSupplierRestrictionStatusID = (select top 1 MDSupplierRestrictionStatusID from MDSupplierRestrictionStatus where EventCode = 'REMOVAL_REVISION') THEN
											MDSupplierRestrictionStatusID ELSE  (select top 1 MDSupplierRestrictionStatusID from MDSupplierRestrictionStatus where EventCode = 'REMOVAL_CREATED') END)			
			WHERE SupplierRestrictionID = @SupplierRestrictionID 

			
	END

	IF (@AuthorisationSubmited = 1)
	BEGIN
			update [dbo].[SupplierRestriction]
			Set EditDate = GETDATE(),
			EditUserID = CreatedUserID,
			ConfirmSupplierRemoval = @ConfirmSupplierRemoval,
			MDSupplierRestrictionStatusID = (select top 1 MDSupplierRestrictionStatusID from MDSupplierRestrictionStatus where EventCode = 'REMOVAL_AWAITING')
			WHERE SupplierRestrictionID = @SupplierRestrictionID
	END
	---insert log table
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
			Getdate(),
			SupplierRestrictionID
			FROM SupplierRestriction
			WHERE SupplierRestrictionID = @SupplierRestrictionID


	COMMIT TRANSACTION;

END
GO

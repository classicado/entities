USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[UpdateSupplierRestrictionRemovalDetails]    Script Date: 2025-10-12 12:09:45 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Phumudzo Mamphaga
-- Create date: 2022-09-05
-- Usage:		[dbo].[UpdateSupplierRestrictionRemovalDetails]
-- =============================================
CREATE PROCEDURE [dbo].[UpdateSupplierRestrictionRemovalDetails]
    @SupplierRestrictionID int
   ,@Options int
   ,@SupplierDirectorNumber int
   ,@RemovalEffectiveDate datetime
   ,@RemovalReason int
   ,@ApplyToAllDate int
   ,@ApplytoAllReason int
   ,@MDRemovalReasonID int
   ,@ConfirmSupplierRemoval int
   ,@UserID int
AS
BEGIN
    SET NOCOUNT ON;

		BEGIN TRANSACTION;

			--Update Suppliers Details
		    IF (@Options = 1) 
			BEGIN 
					UPDATE SupplierRestriction
					SET [DateRemoval] = GETDATE(),
						[ApplyToAllDate] = @ApplyToAllDate,
						[ApplyToAllReason] = @ApplytoAllReason,
						[RemovalEffectiveDate] = @RemovalEffectiveDate,
						[MDSupplierRestrictionRemovalReasonID] = @MDRemovalReasonID
					WHERE SupplierRestrictionID = @SupplierRestrictionID
			END 

			--Update Directors Removal Details
		    IF (@Options = 2) 
			BEGIN 
					UPDATE [dbo].[SupplierRestrictionDirector]
					SET [RemoveRestriction] = 1,			
						[RemovalEffectiveDate] = @RemovalEffectiveDate,
						[RemovalReasonID] = @MDRemovalReasonID
					WHERE SupplierRestrictionID = @SupplierRestrictionID AND MasterOwnerShipID = @SupplierDirectorNumber
			END 
			

			----Update supplier restriction
			Declare @StatusID int;
			select top 1 @StatusID = MDSupplierRestrictionStatusID from SupplierRestriction
			where SupplierRestrictionID = @SupplierRestrictionId

			-- if the status of the restriction is revision do not update the status
			IF (@StatusID <> (select top 1 MDSupplierRestrictionStatusID from MDSupplierRestrictionStatus
			where EventCode = 'REMOVAL_REVISION'))
				BEGIN
					update SupplierRestriction
										set EditDate = GETDATE(),
										EditUserID = @UserID,
										ConfirmSupplierRemoval = @ConfirmSupplierRemoval,
										MDSupplierRestrictionStatusID = 7
							where SupplierRestrictionID = @SupplierRestrictionId
				END
			ELSE
				BEGIN
						update SupplierRestriction
										set EditDate = GETDATE(),
										EditUserID = @UserID,
										ConfirmSupplierRemoval = @ConfirmSupplierRemoval
							where SupplierRestrictionID = @SupplierRestrictionId
				END


		
	
		COMMIT TRANSACTION;
END
GO

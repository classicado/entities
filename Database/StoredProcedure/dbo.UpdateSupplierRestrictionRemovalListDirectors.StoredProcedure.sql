USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[UpdateSupplierRestrictionRemovalListDirectors]    Script Date: 2025-10-12 12:09:45 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
CREATE PROCEDURE [dbo].[UpdateSupplierRestrictionRemovalListDirectors]
   @SupplierRestrictionId VARCHAR(500)
   ,@DirectorsIDList  VARCHAR(500)
   ,@CreatedUserID int
   ,@ConfirmSupplierRemoval int
AS
BEGIN
    SET NOCOUNT ON;

		BEGIN TRANSACTION;
			   		 
					UPDATE [SupplierRestrictionDirector] SET RemoveRestriction = 0
					WHERE  SupplierRestrictionID = @SupplierRestrictionId

					UPDATE [SupplierRestrictionDirector] SET RemoveRestriction = 1 FROM  [SupplierRestrictionDirector]  
					INNER JOIN
					(Select Item as IDS from dbo.SplitString(@DirectorsIDList, ',')) a ON SupplierRestrictionDirector.MasterOwnerShipID = a.IDS

					----Update supplier restriction
					Declare @StatusID int;
					select top 1 @StatusID = MDSupplierRestrictionStatusID from SupplierRestriction
					where SupplierRestrictionID = @SupplierRestrictionId


					--if the status of the removal is revision do not update the status
					IF (@StatusID <> (select top 1 MDSupplierRestrictionStatusID from MDSupplierRestrictionStatus
					where EventCode = 'REMOVAL_REVISION'))
						BEGIN
							update SupplierRestriction
												set EditDate = GETDATE(),
												EditUserID = @CreatedUserID,
												ConfirmSupplierRemoval = @ConfirmSupplierRemoval,
												MDSupplierRestrictionStatusID = 7
									where SupplierRestrictionID = @SupplierRestrictionId
						END
					ELSE
						BEGIN
								update SupplierRestriction
												set EditDate = GETDATE(),
												EditUserID = @CreatedUserID,
												ConfirmSupplierRemoval = @ConfirmSupplierRemoval
									where SupplierRestrictionID = @SupplierRestrictionId
						
						END

	COMMIT TRANSACTION
END
GO

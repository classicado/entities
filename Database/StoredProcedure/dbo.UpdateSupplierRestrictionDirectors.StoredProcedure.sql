USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[UpdateSupplierRestrictionDirectors]    Script Date: 2025-10-12 12:09:45 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[UpdateSupplierRestrictionDirectors]
   @SupplierRestrictionId VARCHAR(500)
   ,@DirectorsIDList  VARCHAR(500)
   ,@CreatedUserID int

AS
BEGIN
    SET NOCOUNT ON;

		BEGIN TRANSACTION;

				Delete from [SupplierRestrictionDirector]
				where SupplierRestrictionID = @SupplierRestrictionId

				----Insert new Restricted directors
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
				(select Top 1 SupplierRestrictionID from [dbo].[SupplierRestriction] where SupplierRestrictionID = @SupplierRestrictionID) as SupplierRestrictionID,
				0,
				1,
				null,
				null,
				@CreatedUserID,
				GETDATE(),
				m.MasterOwnershipID,0
			from [dbo].[MasterOwnership] m
			Where MasterOwnerShipID IN (Select Item from dbo.SplitString( @DirectorsIDList, ',') )

				----Update supplier restriction
				update SupplierRestriction
				set EditDate = GETDATE(),
					EditUserID = @CreatedUserID
				where SupplierRestrictionID = @SupplierRestrictionId

	

		COMMIT TRANSACTION;
END
GO

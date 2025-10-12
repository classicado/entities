USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[UpdateSupplierRestrictionRemovalDirectorsStatus]    Script Date: 2025-10-12 12:09:45 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Phumudzo Mamphaga
-- Create date: 2022-02-14
-- Description:	Create supplier restriction
-- Usage:		EXEC [dbo].[UpdateSupplierRestrictionRemovalDirectorsStatus]
-- =============================================
CREATE PROCEDURE [dbo].[UpdateSupplierRestrictionRemovalDirectorsStatus]
    @SupplierRestrictionId VARCHAR(500)
   ,@DirectorsIDList  VARCHAR(500)

AS
BEGIN
    SET NOCOUNT ON;

		BEGIN TRANSACTION;

	    UPDATE [SupplierRestrictionDirector] SET MDSupplierRestrictionStatusID = (
		Select TOP 1 MDSupplierRestrictionStatusID
													From MDSupplierRestrictionStatus
													Where EventCode = 'REMOVED') FROM  [SupplierRestrictionDirector]  
		INNER JOIN
		(Select Item as IDS from dbo.SplitString(@DirectorsIDList, ',')) a 
		ON SupplierRestrictionDirector.MasterOwnerShipID = a.IDS AND SupplierRestrictionDirector.SupplierRestrictionID = @SupplierRestrictionId
	

		COMMIT TRANSACTION;
END
GO

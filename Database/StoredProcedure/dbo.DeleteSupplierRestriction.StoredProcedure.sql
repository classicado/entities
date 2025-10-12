USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[DeleteSupplierRestriction]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Abram Mmako
-- Create date:
-- Description:	Delete the SupplierRestriction by supplier number
-- =============================================
CREATE PROCEDURE [dbo].[DeleteSupplierRestriction]
(
    @SupplierRestrictionID int,
	@UserId int 
)
AS
BEGIN
	SET NOCOUNT ON;

	BEGIN TRANSACTION [Tran1]

	 BEGIN TRY

	UPDATE SupplierRestriction 
	SET Deleted = 1,
		EditDate = GETDATE(),
		EditUserID = @UserId
	where SupplierRestrictionID = @SupplierRestrictionID
 
	--declare @SupplierRestrictionId int
	--select top 1 @SupplierRestrictionId = SupplierRestrictionID 
	--from SupplierRestriction
	--where SupplierRestrictionID = @SupplierRestrictionID 

	-- delete supplier files
	UPDATE SupplierRestrictionFile
	SET Deleted = 1,
		EditDate = GETDATE(),
		EditUserID = @UserId
	where SupplierRestrictionID = @SupplierRestrictionId

	-- delete supplier directors
	UPDATE SupplierRestrictionDirector
	SET Deleted = 1,
		EditDate = GETDATE(),
		EditUserID = @UserId
	where SupplierRestrictionID = @SupplierRestrictionId

      COMMIT TRANSACTION [Tran1]

  END TRY

  BEGIN CATCH

      ROLLBACK TRANSACTION [Tran1]

  END CATCH 
END
GO

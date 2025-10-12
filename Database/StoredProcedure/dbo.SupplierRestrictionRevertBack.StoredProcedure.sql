USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[SupplierRestrictionRevertBack]    Script Date: 2025-10-12 12:09:45 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Phumudzo Mamphaga
-- Create date: 2022-02-14
-- Description:	Create supplier restriction
-- Usage:		EXEC [dbo].[SupplierRestrictionRevertBack]
-- =============================================
CREATE PROCEDURE [dbo].[SupplierRestrictionRevertBack]
(
@SupplierRestrictionID int
)
AS
BEGIN

		
		--Revert suppliers retriction
		UPDATE [dbo].[SupplierRestriction] 
			SET MDSupplierRestrictionStatusID = 5, 
			    ConfirmSupplierRemoval = 0, 
				RemovalEffectiveDate = GETDATE(),
				DateRemoval = GETDATE()
       WHERE    SupplierRestrictionID = @SupplierRestrictionID


		--Revert suppliers retriction
		UPDATE [dbo].[SupplierRestrictionDirector] SET RemoveRestriction = 0 , RemovalReasonID = 0, RemovalEffectiveDate = GETDATE()
		WHERE SupplierRestrictionID = @SupplierRestrictionID
END
GO

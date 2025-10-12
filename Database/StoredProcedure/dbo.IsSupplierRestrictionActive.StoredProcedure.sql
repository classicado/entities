USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[IsSupplierRestrictionActive]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Phumudzo Mamphaga
-- Create date: 2022-02-14
-- Description:	Create supplier restriction
-- Usage:		EXEC [dbo].[RestrictionAuthorisationReminder]
-- =============================================
CREATE  PROCEDURE [dbo].[IsSupplierRestrictionActive] 
	@SupplierNumber VARCHAR(50)
AS
BEGIN
	SET NOCOUNT ON;

	DECLARE @isSupplierRestrictionActive BIT = 0;

	IF EXISTS (
					select SRS.EventCode 
					from SupplierRestriction SR 
					Inner join MDSupplierRestrictionStatus SRS on SR.MDSupplierRestrictionStatusID = SRS.MDSupplierRestrictionStatusID
					Where SR.SupplierNumber = @SupplierNumber
					AND SR.Deleted = 0
					AND SR.IsActive = 1
					AND SRS.EventCode NOT IN ('EXPIRED', 'RESTRICTION_REJECTED','REMOVED')
			  )
		BEGIN
			SET @isSupplierRestrictionActive = 1
		END

	SELECT @isSupplierRestrictionActive IsSupplierRestrictionActive
END
GO

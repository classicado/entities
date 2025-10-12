USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetSupplierRestrictionDirectorMarkedRemovedList]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[GetSupplierRestrictionDirectorMarkedRemovedList]
(
	@SupplierRestrictionID int
)
AS
BEGIN

	SELECT 

	        CONCAT ( srd.PersonIDNumber + ' -' , srd.LastName + ', ', srd.FirstName) as DirectorName,
			srd.MasterOwnerShipID,
			srd.RemoveRestriction,
			srd.RemovalEffectiveDate,
			srd.RemovalReasonID,
			srd.RemovalEffectiveDate as PerriodFrom

	FROM 
		SupplierRestriction sr
		INNER JOIN SupplierRestrictionDirector srd 
		ON sr.SupplierRestrictionID = srd.SupplierRestrictionID
		
	WHERE
		sr.SupplierRestrictionID = @SupplierRestrictionID AND (srd.MDSupplierRestrictionStatusID = (SELECT TOP 1 MDSupplierRestrictionStatusID FROM [dbo].[MDSupplierRestrictionStatus]
																								    WHERE EventCode = 'REMOVED'))
END
GO

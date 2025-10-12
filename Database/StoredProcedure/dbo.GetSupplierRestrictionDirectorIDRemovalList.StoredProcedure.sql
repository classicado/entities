USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetSupplierRestrictionDirectorIDRemovalList]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[GetSupplierRestrictionDirectorIDRemovalList]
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
			srd.RemovalEffectiveDate as PerriodFrom,
			srd.RemoveRestriction,
			(CASE WHEN (srd.MDSupplierRestrictionStatusID = (SELECT TOP 1 MDSupplierRestrictionStatusID FROM [dbo].[MDSupplierRestrictionStatus]
		 																						  WHERE EventCode = 'REMOVED')) THEN 1 ELSE 0 END) AS Removed,
			(CASE WHEN (srd.MDSupplierRestrictionStatusID = (SELECT TOP 1 MDSupplierRestrictionStatusID FROM [dbo].[MDSupplierRestrictionStatus]
		 																						  WHERE EventCode = 'REMOVAL_AUTHORISED')) THEN 1 ELSE 0 END) AS RemovedAuth,
			(CASE WHEN (srd.RemoveRestriction = 1 AND srd.MDSupplierRestrictionStatusID = 0) THEN 1 ELSE 0 END) AS RemovalEdit,
		    (CASE WHEN (srd.MDSupplierRestrictionStatusID  = 10) THEN 0 ELSE 1 END) AS Restricted,
			(CASE WHEN (srd.MDSupplierRestrictionStatusID IN (SELECT TOP 1 MDSupplierRestrictionStatusID FROM [dbo].[MDSupplierRestrictionStatus]
		 																						  WHERE EventCode = 'RESTRICTION_AUTHORISED')) THEN 1 ELSE 0 END) AS NotRestrictedYet
	FROM 
		SupplierRestriction sr
		INNER JOIN SupplierRestrictionDirector srd 
		ON sr.SupplierRestrictionID = srd.SupplierRestrictionID
	WHERE
		sr.SupplierRestrictionID = @SupplierRestrictionID
END
GO

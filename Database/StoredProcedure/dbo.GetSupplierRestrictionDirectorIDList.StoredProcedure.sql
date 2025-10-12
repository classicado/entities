USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetSupplierRestrictionDirectorIDList]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[GetSupplierRestrictionDirectorIDList]
(
	@SupplierRestrictionID int
)
AS
BEGIN

	SELECT 
			srd.MasterOwnerShipID
	FROM 
		SupplierRestriction sr
		INNER JOIN SupplierRestrictionDirector srd 
		ON sr.SupplierRestrictionID = srd.SupplierRestrictionID
	WHERE
		sr.SupplierRestrictionID = @SupplierRestrictionID
		---AND srd.MDSupplierRestrictionStatusID NOT IN (9,10)
END
GO

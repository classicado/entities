USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetSupplierRestrictionFile]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[GetSupplierRestrictionFile]
(
	@SupplierRestrictionFileID int
)
AS
BEGIN
		SELECT
				SRF.CreatedDate,
				SRF.FileSize,
				SRF.FileURL,
				SRF.SupplierRestrictionFileID,
				SRF.SupplierRestrictionID,
				ST.EventCode
		FROM 
				SupplierRestrictionFile SRF
				INNER JOIN SupplierRestriction SR on SR.SupplierRestrictionID = SRF.SupplierRestrictionID
				LEFT JOIN  MDSupplierRestrictionStatus ST on ST.MDSupplierRestrictionStatusID = SRF.MDSupplierRestrictionStatusID
		WHERE   SRF.SupplierRestrictionFileID = @SupplierRestrictionFileID
END
GO

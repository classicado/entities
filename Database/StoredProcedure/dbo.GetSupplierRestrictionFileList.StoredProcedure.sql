USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetSupplierRestrictionFileList]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Phumudzo Mamphaga
-- Create date: 2022-08-22
-- Description:	Create supplier restriction
-- Usage:		EXEC [dbo].[GetSupplierRestrictionFileList]
-- =============================================
CREATE PROCEDURE [dbo].[GetSupplierRestrictionFileList]
(
	@SupplierRestrictionID int
	
)
AS
BEGIN
		SELECT
				SRF.CreatedDate,
				SRF.FileSize,
				SRF.FileURL,
				SRF.SupplierRestrictionFileID,
				SRF.SupplierRestrictionID,
	    		SRF.CategoryID
		FROM 
				SupplierRestrictionFile SRF
				INNER JOIN SupplierRestriction SR on SR.SupplierRestrictionID = SRF.SupplierRestrictionID			
		WHERE   SR.SupplierRestrictionID = @SupplierRestrictionID 
		AND SRF.Deleted = 0
END
GO

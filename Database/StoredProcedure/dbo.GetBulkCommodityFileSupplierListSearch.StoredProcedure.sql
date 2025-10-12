USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetBulkCommodityFileSupplierListSearch]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[GetBulkCommodityFileSupplierListSearch]
(
	@BulkFileID int 
)
AS
BEGIN
	SET NOCOUNT ON;
	 
	SELECT
        [BulkCommodityFileSupplierID],
        [BulkFileID],
        [MasterSupplierIdentificationID],
        [SupplierNumber],
        [SupplierEditDate]
        
	FROM
        [BulkCommodityFileSupplier]
	WHERE
		(
			BulkFileID = @BulkFileID
		)
 
END
GO

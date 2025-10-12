USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetBulkFileSupplierDetails]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Adolf Mapadimeng
-- Create date:
-- Description:	Selects the details for the specified BulkFileSupplier
-- =============================================
CREATE PROCEDURE [dbo].[GetBulkFileSupplierDetails]
(
    @BulkFileSupplierID int
    
)
AS
BEGIN
	SET NOCOUNT ON;

	SELECT
        [BulkFileSupplierID],
        [BulkFileID],
        [MasterSupplierIdentificationID],
        [SupplierNumber],
        [SupplierEditDate]
        
	FROM
        [BulkFileSupplier]
	WHERE
		BulkFileSupplierID = @BulkFileSupplierID
        
END
GO

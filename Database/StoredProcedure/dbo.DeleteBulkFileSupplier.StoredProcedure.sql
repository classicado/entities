USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[DeleteBulkFileSupplier]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Adolf Mapadimeng
-- Create date:
-- Description:	Delete the specified BulkFileSupplier
-- =============================================
CREATE PROCEDURE [dbo].[DeleteBulkFileSupplier]
(
    @BulkFileSupplierID int
    
)
AS
BEGIN
	SET NOCOUNT ON;

    DELETE FROM BulkFileSupplier
    WHERE
        BulkFileSupplierID = @BulkFileSupplierID
        

END
GO

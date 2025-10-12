USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[DeleteBulkFile]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Adolf Mapadimeng
-- Create date:
-- Description:	Delete the specified BulkFile
-- =============================================
CREATE PROCEDURE [dbo].[DeleteBulkFile]
(
    @BulkFileID int
    
)
AS
BEGIN
	SET NOCOUNT ON;

    DELETE FROM BulkFile
    WHERE
        BulkFileID = @BulkFileID
        

END
GO

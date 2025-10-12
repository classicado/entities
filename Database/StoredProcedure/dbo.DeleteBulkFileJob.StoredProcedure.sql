USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[DeleteBulkFileJob]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Adolf Mapadimeng
-- Create date:
-- Description:	Delete the specified BulkFileJob
-- =============================================
CREATE PROCEDURE [dbo].[DeleteBulkFileJob]
(
    @BulkFileJobID int
    
)
AS
BEGIN
	SET NOCOUNT ON;

    DELETE FROM BulkFileJob
    WHERE
        BulkFileJobID = @BulkFileJobID
        

END
GO

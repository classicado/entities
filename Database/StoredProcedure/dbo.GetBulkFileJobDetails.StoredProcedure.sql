USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetBulkFileJobDetails]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Adolf Mapadimeng
-- Create date:
-- Description:	Selects the details for the specified BulkFileJob
-- =============================================
CREATE PROCEDURE [dbo].[GetBulkFileJobDetails]
(
    @BulkFileJobID int
    
)
AS
BEGIN
	SET NOCOUNT ON;

	SELECT
        [BulkFileJobID],
        [StartTime],
        [EndTime],
        [Trigger],
        [TotalSuppliersCount],
        [Status],
        [ErrorMessage],
        [CreatedDate]
        
	FROM
        [BulkFileJob]
	WHERE
		BulkFileJobID = @BulkFileJobID
        
END
GO

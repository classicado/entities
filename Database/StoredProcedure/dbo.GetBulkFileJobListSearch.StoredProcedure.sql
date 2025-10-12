USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetBulkFileJobListSearch]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Adolf Mapadimeng
-- Create date:
-- Description:	Selects a list of all BulkFileJob for the search criteria
-- =============================================
CREATE PROCEDURE [dbo].[GetBulkFileJobListSearch]
(
	@SearchValue Varchar(500)
)
AS
BEGIN
	SET NOCOUNT ON;

	SET @SearchValue = ISNULL(@SearchValue, '')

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
		(
			[BulkFileJobID] Like '%' + @SearchValue + '%'
		)
	ORDER BY
		[BulkFileJobID]
END
GO

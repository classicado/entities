USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetRFQFileDownloadLogListSearch]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects a list of all RFQFileDownloadLog for the search criteria
-- =============================================
CREATE PROCEDURE [dbo].[GetRFQFileDownloadLogListSearch]
(
	@SearchValue Varchar(500)
)
AS
BEGIN
	SET NOCOUNT ON;

	SET @SearchValue = ISNULL(@SearchValue, '')

	SELECT
        [RFQFileDownloadLogID],
        [RFQFileID],
        [RFQID],
        [FileSize],
        [FileURL],
        [CreatedUserID],
        [CreatedDate],
        [EditUserID],
        [EditDate],
        [Deleted]
        
	FROM
        [RFQFileDownloadLog]
	WHERE
		(
			[RFQFileDownloadLogID] Like '%' + @SearchValue + '%'
		)
	ORDER BY
		[RFQFileDownloadLogID]
END
GO

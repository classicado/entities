USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetRFQFileDownloadLogDetails]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects the details for the specified RFQFileDownloadLog
-- =============================================
CREATE PROCEDURE [dbo].[GetRFQFileDownloadLogDetails]
(
    @RFQFileDownloadLogID int
    
)
AS
BEGIN
	SET NOCOUNT ON;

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
		RFQFileDownloadLogID = @RFQFileDownloadLogID
        
END
GO

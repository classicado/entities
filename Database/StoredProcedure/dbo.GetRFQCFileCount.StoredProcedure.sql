USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetRFQCFileCount]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
--=============================================
-- Author:		Mphoke Mashabela
-- Description:	Get fiel count from a table called RFQAwardingFile
-- =============================================
-- [GetRFQCommentHistory] '89FCF75F-7150-4B29-B845-F92385D1B754'
-- [GetRFQCFileCount] 'AE3AEEF5-3977-4E66-868A-E9D54B81EAD5'
CREATE PROCEDURE [dbo].[GetRFQCFileCount] 
(
	@CSDRFQCode uniqueidentifier
)
AS
BEGIN
	SET NOCOUNT ON;

	SELECT
		
		 rc.RFQID
		 , COUNT(rc.RFQID) as 'fileCount'	
		
	FROM RFQAwardingFile rc
		
	WHERE rc.CSDRFQCode = @CSDRFQCode
	AND Deleted != 1
	GROUP BY rc.RFQID 
	

END
GO

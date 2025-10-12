USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetRFQCommentHistory]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
--=============================================
-- Author:		Abram Mmako
-- Description:	Get Supplier Restriction Comment History
-- =============================================
-- [GetRFQCommentHistory] '89FCF75F-7150-4B29-B845-F92385D1B754'
CREATE PROCEDURE [dbo].[GetRFQCommentHistory] 
(
	@CSDRFQCode uniqueidentifier
)
AS
BEGIN
	SET NOCOUNT ON;

	SELECT
		rc.Comment,
		rc.CreatedDate,
		cd.Name,
		(SELECT COUNT(RFQID)  FROM RFQAwardingFile where Deleted <> 1 )  as 'fileCount',
		cd.Surname
	FROM 
		RFQComment rc
		INNER JOIN ContactDetails cd on rc.CreatedUserId = cd.UserID
	WHERE rc.CSDRFQCode = @CSDRFQCode
	AND rc.Comment IS NOT NULL

END

--select * from RFQAwardingFile
GO

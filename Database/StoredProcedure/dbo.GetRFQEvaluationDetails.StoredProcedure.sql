USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetRFQEvaluationDetails]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- [dbo].[GetRFQEvaluationDetails] '1004'
CREATE PROCEDURE [dbo].[GetRFQEvaluationDetails]
(
    @RFQAwardingFileID int
    
)
AS
BEGIN
	SET NOCOUNT ON;

	SELECT
        [RFQAwardingFileID],
        [RFQID],
        [FileSize],
		--(CASE WHEN D.FileSize < 1000000 THEN
  --         CONCAT(FORMAT(D.FileSize / 1024.0,'N2'), 'KB')
		--ELSE 
  --         CONCAT(FORMAT(D.FileSize / 1048576.0, 'N2'), 'MB')
		--END) AS [FileSize],
        [FileURL],
        [CreatedUserID],
		(SELECT distinct top 1  Email FROM ContactDetails where UserID= CreatedUserID) as 'UploadedBy',
        [CreatedDate],
		[CSDRFQCode] ,
		(SELECT COUNT(RFQID)  FROM RFQAwardingFile where Deleted <> 1 )  as 'fileCount',
        [EditUserID],
        [EditDate],
        [Deleted]
		
        
	FROM
        [RFQAwardingFile] D
	WHERE
		RFQAwardingFileID =  @RFQAwardingFileID
        
END
GO

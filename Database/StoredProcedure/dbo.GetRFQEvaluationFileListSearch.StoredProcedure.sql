USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetRFQEvaluationFileListSearch]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Adolf Mapadimeng
-- Create date:
-- Description:	Selects a list of all RFQAwardingFile for the search criteria
-- Edited By Author: Boipelo Phiri
-- Create date:2025 - 02 - 26
-- =============================================
CREATE   PROCEDURE [dbo].[GetRFQEvaluationFileListSearch] 
(
	@SearchValue Varchar(500)
)
AS
BEGIN
	SET NOCOUNT ON;

	SET @SearchValue = ISNULL(@SearchValue, '')

	SELECT
		
        f.[RFQAwardingFileID],
        f.[RFQID],
        f.[FileSize],
        f.[FileURL],
        f.[CreatedUserID],
        f.[CreatedDate],
		(SELECT Email FROM ContactDetails where UserID= f.CreatedUserID) as 'UploadedBy',
		(SELECT COUNT(RFQID)  FROM RFQAwardingFile where Deleted <> 1)  as 'fileCount',
        f.[EditUserID],
        f.[EditDate],
        f.[Deleted],
		
		ISNULL(RFQEvaluationSupportDocumentTypeTitle,'') as RFQEvaluationSupportDocumentTypeTitle, 
        t.MDRFQEvaluationSupportDocumentTypeID ,
        t.Name as MDRFQEvaluationSupportDocumentType ,
		c.Email as CreatedBy
	

	FROM
        [RFQAwardingFile] f
		LEFT JOIN [RFQ] r ON f.[RFQID] = r.[RFQID]
		LEFT JOIN [MDRFQEvaluationSupportDocumentTypes] t on t.MDRFQEvaluationSupportDocumentTypeID = f.MDRFQEvaluationSupportDocumentTypeID
		INNER JOIN contactdetails c on c.UserID = f.CreatedUserID
	WHERE
		(
			f.RFQID = CAST(@SearchValue AS int)
		)
	ORDER BY
		f.[RFQAwardingFileID] DESC
END
GO

USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetRFQFileListSearch]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Adolf Mapadimeng
-- Create date:
-- Description:	Selects a list of all RFQFile for the search criteria
-- =============================================
CREATE   PROCEDURE [dbo].[GetRFQFileListSearch]
(
	@SearchValue Varchar(500)
)
AS
BEGIN
	SET NOCOUNT ON;

	SET @SearchValue = ISNULL(@SearchValue, '')

	SELECT
        f.[RFQFileID],
        f.[RFQID],
        f.[FileSize],
        f.[FileURL],
        f.[CreatedUserID],
        f.[CreatedDate],
        f.[EditUserID],
        f.[EditDate],
        f.[Deleted],
		r.[MDRFQStatusID],
       
        ISNULL(IsMandatoryDocument,0) as IsMandatoryDocument,
		ISNULL(RFQDocumentTypeTitle,'') as RFQDocumentTypeTitle, 
        t.MDRFQDocumentTypeID ,
        t.Name as MDRFQDocumentType ,
		c.Email as CreatedBy
	FROM
        [RFQFile] f
		LEFT JOIN [RFQ] r ON f.[RFQID] = r.[RFQID]
		LEFT JOIN [MDRFQDocumentTypes] t on t.MDRFQDocumentTypeID = f.MDRFQDocumentTypeID
		INNER JOIN contactdetails c on c.UserID = f.CreatedUserID

	WHERE
		(
			f.RFQID = CAST(@SearchValue AS int)
		)
	ORDER BY
		f.[RFQFileID] DESC
END
GO

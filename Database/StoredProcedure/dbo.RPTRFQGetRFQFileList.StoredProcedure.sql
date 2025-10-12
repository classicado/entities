USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTRFQGetRFQFileList]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Sinikiwe Jumba
-- Create date:
-- Description:	Selects a list of all RFQFile for the search criteria specific for Report Details RFQ
-- =============================================
CREATE     PROCEDURE [dbo].[RPTRFQGetRFQFileList]
(
    @RFQNUMBER varchar(Max)
)
AS
BEGIN
    SET NOCOUNT ON;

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
		r.OOsRFQCode,
        CASE 
            WHEN ISNULL(f.IsMandatoryDocument, 0) = 1 THEN 'Yes'
            ELSE 'No'
        END AS IsMandatoryDocument,
        ISNULL(f.RFQDocumentTypeTitle, '') AS RFQDocumentTypeTitle,
        t.Name AS MDRFQDocumentType, -- Changed to return the Name instead of MDRFQDocumentTypeID
        c.Email AS CreatedBy
    FROM
        [RFQFile] f
        LEFT JOIN [RFQ] r ON f.[RFQID] = r.[RFQID]
        LEFT JOIN [MDRFQDocumentTypes] t ON t.MDRFQDocumentTypeID = f.MDRFQDocumentTypeID
        INNER JOIN [contactdetails] c ON c.UserID = f.CreatedUserID
    WHERE 
        r.OOsRFQCode =  @RFQNUMBER
    ORDER BY
        f.[RFQFileID] DESC;
END;
GO

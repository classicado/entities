USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetRFQFileDetails]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:      Adolf Mapadimeng
-- Create date:
-- Description: Selects the details for the specified RFQFile
-- =============================================
CREATE     PROCEDURE [dbo].[GetRFQFileDetails]
(
    @RFQFileID int
    
)
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
        [RFQFileID],
        [RFQID],
        [FileSize],
        [FileURL],
        [CreatedUserID],
        R.[CreatedDate],
        [EditUserID],
        [EditDate],
        [Deleted],
        
        ISNULL(IsMandatoryDocument,0) as IsMandatoryDocument,
        ISNULL(RFQDocumentTypeTitle,'') as RFQDocumentTypeTitle,
        t.MDRFQDocumentTypeID ,
        t.Name as MDRFQDocumentType
    FROM
        [RFQFile] R
        LEFT JOIN [MDRFQDocumentTypes] t on t.MDRFQDocumentTypeID = R.MDRFQDocumentTypeID
    WHERE
        RFQFileID = @RFQFileID
        
END
GO

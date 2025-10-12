USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetRPTRFQFunctionalEvaluationCriteria]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[GetRPTRFQFunctionalEvaluationCriteria]
    @RFQNumber varchar(30)
AS
BEGIN

	WITH RankedCriteria AS (
    SELECT 
        c.CriteriaID,
        r.OOsRFQCode,
        c.CriteriaDescription, 
        c.Weight, 
        e.CriteriaEntryID, 
        e.Description AS ScoreCriteriaDescription, 
        e.Value AS ValueOfScore, 
        a.AttachmentID, 
        a.Heading AS SupportingEvidence,
        ROW_NUMBER() OVER (ORDER BY c.CriteriaID) AS RowNum
    FROM 
        RFQCriteria c
    INNER JOIN 
        RFQ r ON c.RFQID = r.RFQID
    LEFT JOIN 
        RFQCriteriaEntry e ON c.CriteriaID = e.CriteriaID
    LEFT JOIN 
        RFQCriteriaAttachments a ON c.CriteriaID = a.CriteriaID
    WHERE 
        c.Deleted = 0 
        AND (e.Deleted = 0 OR e.Deleted IS NULL) 
        AND (a.Deleted = 0 OR a.Deleted IS NULL) 
        AND r.OOsRFQCode = @RFQNumber
)
SELECT 
    RowNum,
    CriteriaID,
    OOsRFQCode,
    CriteriaDescription,
    Weight,
    CriteriaEntryID,
    ScoreCriteriaDescription,
    ValueOfScore,
    AttachmentID,
    SupportingEvidence
FROM 
    RankedCriteria
ORDER BY 
    RowNum, CriteriaID, CriteriaEntryID, AttachmentID;



END;
GO

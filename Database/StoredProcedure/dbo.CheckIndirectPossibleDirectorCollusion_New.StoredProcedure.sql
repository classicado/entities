USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[CheckIndirectPossibleDirectorCollusion_New]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
create      PROCEDURE [dbo].[CheckIndirectPossibleDirectorCollusion_New]
AS
BEGIN
	SET NOCOUNT ON;


	-- Check all the posible supplier collusion of the directors

	IF OBJECT_ID('tempdb..#SubmittedRFQs') IS NOT NULL 
    DROP TABLE #SubmittedRFQs;

CREATE TABLE #SubmittedRFQs (
    RowID INT,
    RFQId INT,
    SupplierNumber VARCHAR(100) COLLATE Latin1_General_CI_AS
);

-- fist thing, get all submitted RFQs with supplier counts
WITH RFQSubmissionCounts AS (
    SELECT 
        A.RFQID,
        COUNT(B.SupplierNumber) as SubmittedSupplierCount
    FROM [dbo].[RFQ] A WITH(NOLOCK)
    INNER JOIN [dbo].LinkSupplierRFQ B WITH(NOLOCK) ON B.RFQID = A.RFQID
    WHERE A.MDRFQStatusID IN (4,5) -- closed=4 or awarded RFQs=5
    AND A.ValidityDate >= GETDATE() -- RFQs that have not expired
    AND B.MDRFQItemDetailQuotationStatusID = 2 -- submitted RFQ
    GROUP BY A.RFQID
)

INSERT INTO #SubmittedRFQs
-- here we get all RFQ that have not expired and the supplier number for all that were submitted
-- exclude RFQs that have only one submitted supplier
SELECT 
    ROW_NUMBER() OVER (ORDER BY A.IndirectPossibleCollusionLastCheckedDate DESC) AS RowID,
    A.RFQID, 
    B.SupplierNumber COLLATE Latin1_General_CI_AS
FROM [dbo].[RFQ] A WITH(NOLOCK)
INNER JOIN [dbo].LinkSupplierRFQ B WITH(NOLOCK) ON B.RFQID = A.RFQID
INNER JOIN RFQSubmissionCounts C ON C.RFQID = A.RFQID
WHERE A.MDRFQStatusID IN (4,5) -- closed=4 or awarded RFQs=5
AND A.ValidityDate >= GETDATE() -- RFQs that have not expired
AND B.MDRFQItemDetailQuotationStatusID = 2 -- submitted RFQ
AND C.SubmittedSupplierCount > 1; -- Only include RFQs with more than one submitted supplier

	WITH CollusionData AS (
        SELECT 
            S.RFQId,
            S.SupplierNumber,
            MSI.MasterSupplierIdentificationID
        FROM #SubmittedRFQs S
        INNER JOIN [dbo].MasterSupplierIdentification MSI WITH (NOLOCK)
            ON S.SupplierNumber = MSI.SupplierNumber COLLATE Latin1_General_CI_AS
    )
    -- Perform operations in bulk rather than looping
    SELECT RFQId, MasterSupplierIdentificationID INTO #CollusionProcessing
    FROM CollusionData;

	-- Delete existing collusion records for all RFQs in batch
    EXEC DeleteIndirectPossibleCollusionBatch;

    -- Detect collusion and insert new records
    EXEC DetectCollusionBatch;

	-- Update processed RFQs in bulk
    UPDATE R
    SET IndirectPossibleCollusionLastCheckedDate = GETDATE(),
        IndirectPossibleCollusionChecked = 1
    FROM [dbo].[RFQ]  R
    INNER JOIN #CollusionProcessing C ON R.RFQID = C.RFQId;

    -- Cleanup
    DROP TABLE #SubmittedRFQs;
    DROP TABLE #CollusionProcessing;

End;
GO

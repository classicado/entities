USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[UpdateRFQCriteria]    Script Date: 2025-10-12 12:09:45 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[UpdateRFQCriteria]
    @RFQIDOut INT,
    @EditUserID INT,
    @FunctionalityEvaluationRequired BIT,
    @MinimumThresholdScore DECIMAL(18, 2),
    @MaximumScore DECIMAL(18, 2),
	@GoalsTable dbo.RFQGoalsType READONLY,
    @CriteriaTable dbo.RFQCriteriaType READONLY,
    @AttachmentsTable dbo.RFQCriteriaAttachmentsType READONLY,
    @CriteriaEntriesTable dbo.RFQCriteriaEntryType READONLY-- New table type for Criteria Entries
AS
BEGIN

    SET NOCOUNT ON;

    -- The table types should be populated before executing the MERGE operations, 
    -- either via passing them as parameters or manually inserting data here.
	  PRINT 'Update RFQ Criteria.';
-- Declare a temporary table to store the results
DECLARE @OutputTable TABLE
(
    CriteriaID INT,
    RFQID INT,
    CriteriaDescription NVARCHAR(MAX),
    Weight DECIMAL(18, 2),
    CreatedUserID INT,
    CreatedDate DATETIME,
    EditedUserID INT,
    EditedDate DATETIME,
    Deleted BIT,
    FunctionalityEvaluationRequired BIT,
    MinimumThresholdScore DECIMAL(18, 2),
    MaximumScore DECIMAL(18, 2)
);
    -- Perform the MERGE operation and capture the results
    MERGE INTO dbo.RFQCriteria AS target
    USING @CriteriaTable AS source
    ON (target.CriteriaID = source.CriteriaID AND target.RFQID = @RFQIDOut)
    WHEN MATCHED THEN
        UPDATE SET 
            target.CriteriaDescription = source.CriteriaDescription,
            target.Weight = source.Weight,
            target.EditedUserID = @EditUserID,
            target.EditedDate = GETDATE(),
            target.Deleted = 0, -- Reactivates the criteria if it was previously deleted
            target.FunctionalityEvaluationRequired = @FunctionalityEvaluationRequired,
            target.MinimumThresholdScore = @MinimumThresholdScore,
            target.MaximumScore = @MaximumScore
    WHEN NOT MATCHED BY TARGET THEN
        INSERT (RFQID, CriteriaDescription, Weight, CreatedUserID, CreatedDate, EditedUserID, EditedDate, Deleted, FunctionalityEvaluationRequired, MinimumThresholdScore, MaximumScore)
        VALUES (@RFQIDOut, source.CriteriaDescription, source.Weight, source.CreatedUserID, GETDATE(), @EditUserID, GETDATE(), source.Deleted, @FunctionalityEvaluationRequired, @MinimumThresholdScore, @MaximumScore)
    OUTPUT 
        INSERTED.CriteriaID,
        INSERTED.RFQID,
        INSERTED.CriteriaDescription,
        INSERTED.Weight,
        INSERTED.CreatedUserID,
        INSERTED.CreatedDate,
        INSERTED.EditedUserID,
        INSERTED.EditedDate,
        INSERTED.Deleted,
        INSERTED.FunctionalityEvaluationRequired,
        INSERTED.MinimumThresholdScore,
        INSERTED.MaximumScore
    INTO @OutputTable;

    ---- Return the results
    SELECT * FROM @OutputTable;

    -- Update RFQ Criteria Attachments
    MERGE INTO dbo.RFQCriteriaAttachments AS target
    USING @AttachmentsTable AS source
    ON (target.AttachmentID = source.AttachmentID AND target.RFQID = @RFQIDOut)
    WHEN MATCHED THEN
        UPDATE SET 
            target.CriteriaID = source.CriteriaID,
            target.Heading = source.Heading,
            target.Content = source.Content,
            target.EditedUserID = @EditUserID,
            target.EditedDate = GETDATE(),
            target.Deleted = 0  -- Reactivates the attachment if it was previously deleted
    WHEN NOT MATCHED BY TARGET THEN
        INSERT (RFQID, CriteriaID, Heading, Content, CreatedUserID, CreatedDate, EditedUserID, EditedDate, Deleted)
        VALUES (@RFQIDOut, source.CriteriaID, source.Heading, source.Content, source.CreatedUserID, GETDATE(), @EditUserID, GETDATE(), source.Deleted);

    -- Update RFQ Criteria Entries
    MERGE INTO dbo.RFQCriteriaEntry AS target
    USING @CriteriaEntriesTable AS source
    ON (target.CriteriaEntryID = source.CriteriaEntryID AND target.RFQID = @RFQIDOut)
    WHEN MATCHED THEN
        UPDATE SET 
            target.CriteriaID = source.CriteriaID,
            target.Description = source.Description,
            target.Value = source.Value,
            target.EditedUserID = @EditUserID,
            target.EditedDate = GETDATE(),
            target.Deleted = 0  -- Reactivates the entry if it was previously deleted
    WHEN NOT MATCHED BY TARGET THEN
        INSERT (RFQID, CriteriaID, Description, Value, CreatedUserID, CreatedDate, EditedUserID, EditedDate, Deleted)
        VALUES (@RFQIDOut, source.CriteriaID, source.Description, source.Value, source.CreatedUserID, GETDATE(), @EditUserID, GETDATE(), source.Deleted);
END;
GO

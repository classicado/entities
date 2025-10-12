USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateRFQEvaluationCriteria]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE[dbo].[AddUpdateRFQEvaluationCriteria]
    @CriteriaTable dbo.RFQCriteriaTypeV2 READONLY,
    @AttachmentsTable dbo.RFQCriteriaAttachmentsTypeV2 READONLY,
    @CriteriaEntriesTable dbo.RFQCriteriaEntryTypeV2 READONLY
AS
BEGIN
    SET NOCOUNT ON;

    -- Declare TempIDMapping table
    DECLARE @TempIDMapping TABLE (
        TempID UNIQUEIDENTIFIER,
        CriteriaID INT
    );

    BEGIN TRANSACTION;
    BEGIN TRY
        -- Insert or Update the Criteria table
			  INSERT INTO RFQCriteria (RFQID,CriteriaDescription, Weight, CreatedUserID, CreatedDate, EditedUserID, EditedDate,FunctionalityEvaluationRequired,MinimumThresholdScore,MaximumScore, Deleted, TempID)
			OUTPUT inserted.CriteriaID, inserted.TempID INTO @TempIDMapping (CriteriaID, TempID)
			SELECT 
				CT.RFQID,
				CT.CriteriaDescription,
				CT.Weight,
				CT.CreatedUserID,
				CT.CreatedDate,
				CT.EditedUserID,
				CT.EditedDate,
				CT.FunctionalityEvaluationRequired,
				CT.MinimumThresholdScore,
				CT.MaximumScore,
				CT.Deleted,
				CT.TempID
			FROM @CriteriaTable CT
			WHERE CT.CriteriaID = 0;

        UPDATE C
        SET 
            C.CriteriaDescription = CT.CriteriaDescription,
            C.Weight = CT.Weight,
            C.EditedUserID = CT.EditedUserID,
            C.EditedDate = CT.EditedDate,
			C.FunctionalityEvaluationRequired = CT.FunctionalityEvaluationRequired,
			C.MinimumThresholdScore = CT.MinimumThresholdScore,
			C.MaximumScore = CT.MaximumScore,
            C.Deleted = CT.Deleted
        FROM RFQCriteria C
        INNER JOIN @CriteriaTable CT ON C.CriteriaID = CT.CriteriaID
        WHERE CT.CriteriaID > 0;

        -- Insert or Update the CriteriaEntries table
        INSERT INTO dbo.RFQCriteriaEntry (CriteriaID, RFQID, Description, Value, CreatedUserID, CreatedDate, EditedUserID, EditedDate, Deleted, TempID)
        SELECT 
            COALESCE(M.CriteriaID, CE.CriteriaID),
            CE.RFQID,
            CE.Description,
            CE.Value,
            CE.CreatedUserID,
            CE.CreatedDate,
            CE.EditedUserID,
            CE.EditedDate,
            CE.Deleted,
            CE.TempID
        FROM @CriteriaEntriesTable CE
        LEFT JOIN @TempIDMapping M ON CE.TempID = M.TempID;

        UPDATE CE
        SET 
            CE.Description = CET.Description,
            CE.Value = CET.Value,
            CE.EditedUserID = CET.EditedUserID,
            CE.EditedDate = CET.EditedDate,
            CE.Deleted = CET.Deleted
        FROM RFQCriteriaEntry CE
        INNER JOIN @CriteriaEntriesTable CET ON CE.CriteriaEntryID = CET.CriteriaEntryID
        WHERE CET.CriteriaEntryID > 0;

        -- Insert or Update the Attachments table
        INSERT INTO RFQCriteriaAttachments (CriteriaID, RFQID, Heading, Content, CreatedUserID, CreatedDate, EditedUserID, EditedDate, Deleted, TempID)
        SELECT 
            COALESCE(M.CriteriaID, A.CriteriaID),
            A.RFQID,
            A.Heading,
            A.Content,
            A.CreatedUserID,
            A.CreatedDate,
            A.EditedUserID,
            A.EditedDate,
            A.Deleted,
            A.TempID
        FROM @AttachmentsTable A
        LEFT JOIN @TempIDMapping M ON A.TempID = M.TempID;

        UPDATE A
        SET 
            A.Heading = AT.Heading,
            A.Content = AT.Content,
            A.EditedUserID = AT.EditedUserID,
            A.EditedDate = AT.EditedDate,
            A.Deleted = AT.Deleted
        FROM RFQCriteriaAttachments A
        INNER JOIN @AttachmentsTable AT ON A.AttachmentID = AT.AttachmentID
        WHERE AT.AttachmentID > 0;

        COMMIT TRANSACTION;
    END TRY
    BEGIN CATCH
        ROLLBACK TRANSACTION;
        DECLARE @ErrorMessage NVARCHAR(4000), @ErrorSeverity INT, @ErrorState INT;
        SELECT 
            @ErrorMessage = ERROR_MESSAGE(),
            @ErrorSeverity = ERROR_SEVERITY(),
            @ErrorState = ERROR_STATE();
        RAISERROR (@ErrorMessage, @ErrorSeverity, @ErrorState);
    END CATCH;
END;
GO

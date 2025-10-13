USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[DeleteCriteriaByCriteriaID]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[DeleteCriteriaByCriteriaID]
    @CriteriaIds VARCHAR(MAX)
AS
BEGIN
    SET NOCOUNT ON;

    BEGIN TRANSACTION;

    BEGIN TRY
        -- Split the comma-separated IDs into a table variable using dbo.SPLIT_DELIMITED_STRING
        DECLARE @IdsTable TABLE (CriteriaID INT);
        INSERT INTO @IdsTable (CriteriaID)
        SELECT TRY_CAST(Value AS INT)
        FROM dbo.SPLIT_DELIMITED_STRING(@CriteriaIds, ',')
        WHERE ISNUMERIC(Value) = 1;

        -- Check if all Criteria exist and are not already deleted
        IF NOT EXISTS (
            SELECT 1 FROM [RFQCriteria]
            WHERE CriteriaID IN (SELECT CriteriaID FROM @IdsTable)
              AND Deleted = 0
        )
        BEGIN
            RAISERROR('One or more Criteria do not exist or are already deleted.', 16, 1);
            ROLLBACK TRANSACTION;
            RETURN;
        END

        -- Soft delete related Criteria Entries
        UPDATE [RFQCriteriaEntry]
        SET Deleted = 1, EditedDate = GETDATE()
        WHERE CriteriaID IN (SELECT CriteriaID FROM @IdsTable);

        -- Soft delete related Attachments
        UPDATE [RFQCriteriaAttachments]
        SET Deleted = 1, EditedDate = GETDATE()
        WHERE CriteriaID IN (SELECT CriteriaID FROM @IdsTable);

        -- Soft delete Criteria itself
        UPDATE [RFQCriteria]
        SET Deleted = 1, EditedDate = GETDATE()
        WHERE CriteriaID IN (SELECT CriteriaID FROM @IdsTable);

        COMMIT TRANSACTION;

        PRINT 'Soft delete successful for provided CriteriaIDs.';
    END TRY

    BEGIN CATCH
        ROLLBACK TRANSACTION;
        PRINT 'Error occurred: ' + ERROR_MESSAGE();
        THROW;
    END CATCH;
END;
GO
